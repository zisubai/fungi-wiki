package evidence

import (
	"context"
	"errors"
	"net/url"
	"regexp"
	"strings"
	"time"

	"github.com/jackc/pgx/v5"
)

var (
	ErrDuplicate = errors.New("该条证据已存在或正在审核，请勿重复提交")
	ErrConflict  = errors.New("已有同名文献或书目信息冲突，请核对标题、标识和发表信息")
	doiPrefix    = regexp.MustCompile(`(?i)^(doi:\s*|https?://(dx\.)?doi\.org/)`)
	doiPattern   = regexp.MustCompile(`^10\.[0-9]{4,9}/[^\s]+$`)
	pmidPattern  = regexp.MustCompile(`^[0-9]{1,80}$`)
)

type submission struct {
	SpeciesID string `json:"speciesId"`
	CreateInput
}

func canonicalDOI(raw string) string {
	v := strings.TrimSpace(raw)
	if strings.Contains(v, "://") && doiPrefix.MatchString(v) {
		if u, err := url.Parse(v); err == nil {
			v = strings.TrimPrefix(u.Path, "/")
		}
	}
	return strings.ToLower(doiPrefix.ReplaceAllString(v, ""))
}

func normalize(in *CreateInput) error {
	in.Abstract = strings.TrimSpace(in.Abstract)
	if len([]rune(in.Abstract)) > 4000 {
		return errors.New("摘要最多 4000 字")
	}
	in.Authors = strings.TrimSpace(in.Authors)
	in.Journal = strings.TrimSpace(in.Journal)
	in.Title = strings.TrimSpace(in.Title)
	in.Conclusion = strings.TrimSpace(in.Conclusion)
	in.PMID = strings.TrimSpace(in.PMID)
	in.SourceURL = strings.TrimSpace(in.SourceURL)
	in.DOI = canonicalDOI(in.DOI)
	if in.SourceURL != "" {
		u, err := url.Parse(in.SourceURL)
		if err != nil || (u.Scheme != "https" && u.Scheme != "http") || u.Hostname() == "" || u.User != nil {
			return errors.New("请输入完整的 HTTP 或 HTTPS 来源链接")
		}
		if doiPrefix.MatchString(in.SourceURL) {
			d := canonicalDOI(in.SourceURL)
			if in.DOI != "" && in.DOI != d {
				return errors.New("DOI 与来源链接不一致")
			}
			in.DOI = d
		}
	}
	if in.Title == "" || in.Conclusion == "" {
		return errors.New("请填写标题和结论")
	}
	if in.DOI != "" && (!doiPattern.MatchString(in.DOI) || len(in.DOI) > 255) {
		return errors.New("DOI 格式有误")
	}
	if in.PMID != "" && !pmidPattern.MatchString(in.PMID) {
		return errors.New("PMID 只能填写数字")
	}
	if in.PublicationYear != nil && (*in.PublicationYear < 1000 || *in.PublicationYear > time.Now().Year()+1) {
		return errors.New("请核对发表年份")
	}
	if len([]rune(in.Journal)) > 255 {
		return errors.New("期刊名称过长")
	}
	switch in.EvidenceLevel {
	case "":
		in.EvidenceLevel = "medium"
	case "low", "medium", "high", "expert_verified":
	default:
		return errors.New("证据等级无效")
	}
	return nil
}

// Serialize the short identity check and insert across admin submissions and approvals.
// Existing records are reused only with a matching stable identifier and title.
func match(ctx context.Context, tx pgx.Tx, s submission) (string, error) {
	if _, err := tx.Exec(ctx, "SELECT pg_advisory_xact_lock(748203719)"); err != nil {
		return "", err
	}
	rows, err := tx.Query(ctx, `SELECT id::text,title,coalesce(doi,''),coalesce(pmid,''),coalesce(source_url,''),coalesce(authors,''),coalesce(journal,''),publication_year
 FROM literatures WHERE lower(trim(title))=lower($1)
 OR ($2<>'' AND lower(regexp_replace(trim(doi),'^(doi:\s*|https?://(dx[.])?doi[.]org/)','','i'))=$2)
 OR ($3<>'' AND trim(pmid)=$3) OR ($4<>'' AND trim(source_url)=$4)`, s.Title, s.DOI, s.PMID, s.SourceURL)
	if err != nil {
		return "", err
	}
	defer rows.Close()
	var lid string
	for rows.Next() {
		var id, title, d, p, u, authors, journal string
		var year *int
		if err = rows.Scan(&id, &title, &d, &p, &u, &authors, &journal, &year); err != nil {
			return "", err
		}
		d = canonicalDOI(d)
		p = strings.TrimSpace(p)
		sameID := s.DOI != "" && d == s.DOI || s.PMID != "" && p == s.PMID || s.SourceURL != "" && strings.TrimSpace(u) == s.SourceURL
		if s.PublicationYear != nil && (year == nil || *year != *s.PublicationYear) ||
			s.Authors != "" && !strings.EqualFold(strings.TrimSpace(authors), s.Authors) ||
			s.Journal != "" && !strings.EqualFold(strings.TrimSpace(journal), s.Journal) {
			return "", ErrConflict
		}
		if lid != "" || !sameID || !strings.EqualFold(strings.TrimSpace(title), s.Title) || s.DOI != "" && s.DOI != d || s.PMID != "" && s.PMID != p {
			return "", ErrConflict
		}
		lid = id
	}
	if err = rows.Err(); err != nil {
		return "", err
	}
	return lid, nil
}

func (r *PostgresRepository) Submit(ctx context.Context, v, user string, in CreateInput) (string, error) {
	tx, err := r.pool.Begin(ctx)
	if err != nil {
		return "", err
	}
	defer tx.Rollback(ctx)
	sid, err := resolve(ctx, tx, v)
	if err != nil {
		return "", err
	}
	if in.FunctionTagID != "" {
		var tag string
		if err = tx.QueryRow(ctx, "SELECT id::text FROM function_tags WHERE id::text=$1", in.FunctionTagID).Scan(&tag); errors.Is(err, pgx.ErrNoRows) {
			return "", ErrNotFound
		} else if err != nil {
			return "", err
		}
	}
	s := submission{sid, in}
	lid, err := match(ctx, tx, s)
	if err != nil {
		return "", err
	}
	var duplicate bool
	err = tx.QueryRow(ctx, `SELECT EXISTS(SELECT 1 FROM evidences WHERE species_id=$1::uuid AND literature_id=NULLIF($2,'')::uuid
 AND lower(trim(conclusion))=lower($3) AND function_tag_id IS NOT DISTINCT FROM NULLIF($4,'')::uuid)
 OR EXISTS(SELECT 1 FROM audit_records WHERE entity_type='evidence' AND status='pending'
 AND evidence_submission->>'speciesId'=$1::uuid::text AND lower(evidence_submission->>'conclusion')=lower($3)
 AND evidence_submission->>'functionTagId'=$4 AND (lower(evidence_submission->>'title')=lower($5)
 OR ($6<>'' AND evidence_submission->>'doi'=$6) OR ($7<>'' AND evidence_submission->>'pmid'=$7)
 OR ($8<>'' AND evidence_submission->>'sourceUrl'=$8)))`, sid, lid, in.Conclusion, in.FunctionTagID, in.Title, in.DOI, in.PMID, in.SourceURL).Scan(&duplicate)
	if err != nil {
		return "", err
	}
	if duplicate {
		return "", ErrDuplicate
	}
	var id string
	err = tx.QueryRow(ctx, `INSERT INTO audit_records(entity_type,entity_id,action,submitter_id,evidence_submission)
 VALUES('evidence',gen_random_uuid(),'publish',$1::uuid,$2) RETURNING id::text`, user, s).Scan(&id)
	if err != nil {
		return "", err
	}
	return id, tx.Commit(ctx)
}

func Publish(ctx context.Context, tx pgx.Tx, auditID, reviewer string) error {
	var s submission
	var eid string
	if err := tx.QueryRow(ctx, `SELECT entity_id::text,evidence_submission FROM audit_records WHERE id::text=$1 AND entity_type='evidence' AND status='pending' FOR UPDATE`, auditID).Scan(&eid, &s); err != nil {
		return err
	}
	lid, err := match(ctx, tx, s)
	if err != nil {
		return err
	}
	if lid == "" {
		err = tx.QueryRow(ctx, `INSERT INTO literatures(title,authors,journal,publication_year,doi,pmid,source_url,abstract) VALUES($1,NULLIF($2,''),NULLIF($3,''),$4,NULLIF($5,''),NULLIF($6,''),NULLIF($7,''),NULLIF($8,'')) RETURNING id::text`, s.Title, s.Authors, s.Journal, s.PublicationYear, s.DOI, s.PMID, s.SourceURL, s.Abstract).Scan(&lid)
		if err != nil {
			return err
		}
	} else if s.Abstract != "" {
		cmd, err := tx.Exec(ctx, `UPDATE literatures SET abstract=$2,updated_at=now() WHERE id=$1::uuid AND (coalesce(trim(abstract),'')='' OR abstract=$2)`, lid, s.Abstract)
		if err != nil {
			return err
		}
		if cmd.RowsAffected() == 0 {
			return ErrConflict
		}
	}
	cmd, err := tx.Exec(ctx, `INSERT INTO evidences(id,species_id,function_tag_id,literature_id,conclusion,evidence_level,evidence_score,reviewed_by,reviewed_at)
 SELECT $1::uuid,s.id,NULLIF($3,'')::uuid,$4::uuid,$5,$6,$7,$8::uuid,NOW() FROM species s WHERE s.id=$2::uuid
 AND NOT EXISTS(SELECT 1 FROM evidences WHERE species_id=s.id AND literature_id=$4::uuid AND lower(trim(conclusion))=lower($5) AND function_tag_id IS NOT DISTINCT FROM NULLIF($3,'')::uuid)`, eid, s.SpeciesID, s.FunctionTagID, lid, s.Conclusion, s.EvidenceLevel, s.EvidenceScore, reviewer)
	if err != nil {
		return err
	}
	if cmd.RowsAffected() == 0 {
		return ErrDuplicate
	}
	return nil
}

// History is available to editors only. Never attach unapproved submissions to public lists.
type HistoryItem struct {
	ID      string      `json:"id"`
	Status  string      `json:"status"`
	Comment string      `json:"comment"`
	Input   CreateInput `json:"input"`
}

func (r *PostgresRepository) History(ctx context.Context, v string) ([]HistoryItem, error) {
	sid, err := resolve(ctx, r.pool, v)
	if err != nil {
		return nil, err
	}
	rows, err := r.pool.Query(ctx, `SELECT id::text,status,coalesce(comment,''),evidence_submission
 FROM audit_records WHERE entity_type='evidence' AND evidence_submission->>'speciesId'=$1
 ORDER BY submitted_at DESC LIMIT 20`, sid)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	items := []HistoryItem{}
	for rows.Next() {
		var x HistoryItem
		if err = rows.Scan(&x.ID, &x.Status, &x.Comment, &x.Input); err != nil {
			return nil, err
		}
		items = append(items, x)
	}
	return items, rows.Err()
}

import json
import re
import unicodedata
from collections import Counter
from pathlib import Path

ROOT = Path("tmp/rag")


def clean(value):
    text = unicodedata.normalize("NFKC", str(value or ""))
    return " ".join(re.sub(r"[\u200b\ufeff]", "", text).split())


def documents(rows, counts):
    seen = set()
    for row in rows:
        if row.get("status") != "published":
            counts["excluded"] += 1
            continue
        slug = row["slug"]
        if not re.fullmatch(r"[a-z0-9-]+", slug) or slug in seen:
            raise ValueError(f"invalid or duplicate slug {slug}")
        seen.add(slug)
        names = {}
        for kind, text in [("latin", row["latin"]), ("zh", row["zh"])] + [
            ("alias", a) for a in row["aliases"] or []
        ]:
            value = clean(text)
            if value and value.casefold() not in names:
                names[value.casefold()] = (kind, value)
            elif value:
                counts["duplicate_names"] += 1
        if not clean(row["latin"]):
            raise ValueError(slug)
        base = "/species/" + slug
        label = " ".join(text for kind, text in names.values() if kind != "alias")
        parts = [("name", " | ".join(text for _, text in names.values()), base, [])]
        keys = list(names.values())
        raw = row["taxonomy"] or ""
        if raw.startswith("基础百科 · "):
            lines = raw.splitlines()
            raw = lines[1].split("。来源")[0]
            refs = [r for r in lines[2:] if r.startswith("https://")]
        else:
            refs = []
        if clean(raw):
            parts.append(("taxonomy", label + " " + clean(raw), base, refs))
        used = set()
        for paper in row["papers"] or []:
            doi = re.sub(r"^(?:https?://(?:dx\.)?doi.org/|doi:\s*)", "",
                         clean(paper["doi"]), flags=re.I)
            pmid = clean(paper["pmid"])
            title = clean(paper["title"])
            if doi.startswith("10.0000/") or not title:
                counts["excluded_papers"] += 1
                continue
            identity = (doi or pmid or title).casefold()
            if identity in used:
                counts["duplicate_papers"] += 1
                continue
            used.add(identity)
            if re.fullmatch(r"10\.\d{4,9}/\S+", doi):
                keys.append(("doi", doi))
            if pmid.isdigit():
                keys.append(("pmid", "PMID " + pmid))
            body = clean(" ".join(map(clean, [label, title, paper["journal"], paper["year"],
                                               doi, "PMID " + pmid if pmid else ""])))
            parts.append(("paper", body, base + "#evidence-" + paper["id"], []))
        counts.update(kind for kind, *_ in parts)
        yield slug, label, keys, parts


def snapshot():
    with (ROOT / "public.jsonl").open() as stream:
        counts = Counter()
        data = list(documents((json.loads(line) for line in stream), counts))
    if not data:
        raise ValueError("empty snapshot")
    return data, counts

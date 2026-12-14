"""Run in a directory containing cohort.csv, NCBI taxdump files and inat.zip."""
import csv
import io
import re
import zipfile
from collections import Counter, defaultdict

with open('cohort.csv') as stream:
    rows = list(csv.reader(stream))
by_slug = defaultdict(list)
for row in rows:
    by_slug[row[0]].append(row)
assert len(by_slug) == 37225
names = {r[1] for r in rows}


def records(path):
    with open(path + '.dmp') as stream:
        for line in stream:
            yield line.rstrip('\t|\n').split('\t|\t')


# Keep only names of interest and ancestors of candidate species.
ncbi = defaultdict(list)
for taxid, name, _, kind in records('names'):
    if kind == 'scientific name' and name in names:
        ncbi[name].append(int(taxid))
parents = {}
ranks = {}
for row in records('nodes'):
    tid = int(row[0])
    parents[tid] = int(row[1])
    if row[2] in ('species', 'genus', 'family', 'order', 'class', 'phylum'):
        ranks[tid] = row[2]


def lineage(tid):
    while tid != 1:
        yield tid
        tid = parents[tid]


accepted = {}
for name, ids in ncbi.items():
    valid = [t for t in ids if ranks.get(t) == 'species' and 4751 in lineage(t)]
    if len(valid) == 1:
        accepted[name] = valid[0]
needed = {i for t in accepted.values() for i in lineage(t)}
labels = {}
for taxid, name, _, kind in records('names'):
    if kind == 'scientific name' and int(taxid) in needed:
        labels[int(taxid)] = name
papers = defaultdict(set)
for row in records('citations'):
    if len(row) == 7 and re.fullmatch(r'https://doi.org/10\.\d{4,9}/[a-zA-Z0-9._/-]+', row[4]):
        for taxid in row[6].split():
            if int(taxid) in needed:
                papers[int(taxid)].add(row[4][16:])

archive = zipfile.ZipFile('inat.zip')


def table(filename):
    with io.TextIOWrapper(archive.open(filename + '.csv'), encoding='utf-8-sig') as stream:
        yield from csv.DictReader(stream)


inat = defaultdict(list)
for row in table('taxa'):
    if row['kingdom'] == 'Fungi' and row['taxonRank'] == 'species' and row['scientificName'] in names:
        inat[row['scientificName']].append(row)
zh = defaultdict(set)
for row in table('VernacularNames-chinese-simplified'):
    if re.fullmatch(r'[\u3400-\u9fff]{2,24}', row['vernacularName']):
        zh[row['id']].add(row['vernacularName'])

counts = Counter()
usage = Counter(n for values in zh.values() for n in values)
with open('matches.csv', 'w', newline='') as stream:
    out = csv.writer(stream)
    out.writerow(['slug', 'latin', 'cn', 'ncbi', 'inat', 'dois', 'decision', 'family', 'genus'])
    for slug, sources in by_slug.items():
        _, name, chinese, source, key, url, original, summary = sources[0]
        tid = accepted.get(name)
        refs = inat.get(name, [])
        obs = refs[0] if len(refs) == 1 else {}
        iid = obs.get('id', '')
        cn = next(iter(zh[iid])) if len(zh[iid]) == 1 else ''
        if usage[cn] > 1:
            cn = ''
        taxa = {ranks[t]: labels[t] for t in lineage(tid) if t in ranks} if tid else {}
        family = taxa.get('family') or obs.get('family', '')
        genus = name.split()[0]
        decision = 'catalog'
        if len(sources) != 1 or source != 'UNITE':
            decision = 'review_sources'
        elif not (tid or iid):
            decision = 'no_exact_match'
        elif not (re.fullmatch(r'[A-Z][a-z]+ [a-z-]+', name) and
                  re.fullmatch(r'https://doi.org/10\.15156/BIO/SH\d+\.\d+FU', url) and
                  original.split()[:2] == name.split() and 'UNITE' in summary):
            decision = 'review_name'
        elif any(taxa.get(k) and obs.get(k) and taxa[k] != obs[k]
                 for k in ('phylum', 'class', 'order', 'family', 'genus')):
            decision = 'conflict'
        elif not family or any(t.get('genus') != genus or
                               any(t.get(k) and t[k] not in summary for k in ('phylum', 'class', 'order', 'family'))
                               for t in (obs, taxa) if t):
            decision = 'review_lineage'
        counts[decision] += 1
        if decision == 'catalog':
            counts['chinese'] += bool(cn)
            counts['literature'] += bool(papers[tid])
        out.writerow([slug, name, cn, tid, iid, ' '.join(sorted(papers[tid])), decision, family, genus])
print(counts, len(accepted), len(inat))

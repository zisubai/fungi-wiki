import hashlib
import json
import math
import re
import sqlite3
import sys
from collections import Counter, defaultdict

import numpy as np
import onnxruntime as ort
from tokenizers import Tokenizer

from corpus import ROOT, clean, snapshot

DB = ROOT / "catalog.sqlite"
CHECKSUMS = {
    "model.onnx": "b9837c19ce154ff0726d398ee77abbc03a7faf0476c6f93016c84e531be7ebb5",
    "tokenizer.json": "48cea5d44424912a6fd1ea647bf4fe50b55ab8b1e5879c3275f80e339e8fae26",
}


def normalize(text):
    return clean(text).casefold()


def terms(text):
    for word in re.findall(r"[a-z0-9]+|[\u3400-\u9fff]+", normalize(text)):
        if word.isascii():
            yield word
            n = 3
        else:
            n = min(2, len(word))
        for i in range(len(word) - n + 1):
            yield word[i:i+n]


class Encoder:
    def __init__(self):
        model = ROOT / "model"
        for file, expected in CHECKSUMS.items():
            if hashlib.sha256((model / file).read_bytes()).hexdigest() != expected:
                raise ValueError(file)
        self.tokenizer = Tokenizer.from_file(str(model / "tokenizer.json"))
        self.tokenizer.enable_padding()
        options = ort.SessionOptions()
        options.intra_op_num_threads = 4
        self.session = ort.InferenceSession(str(model / "model.onnx"), options,
                                            providers=["CPUExecutionProvider"])

    def encode(self, texts):
        vectors = []
        for start in range(0, len(texts), 16):
            tokens = self.tokenizer.encode_batch(texts[start:start+16])
            if len(tokens[0].ids) > 512:
                raise ValueError("Oversize chunk")
            fields = {"input_ids": "ids", "attention_mask": "attention_mask",
                      "token_type_ids": "type_ids"}
            feeds = {x.name: np.asarray([getattr(t, fields[x.name]) for t in tokens],
                                        dtype=np.int64) for x in self.session.get_inputs()}
            cls = self.session.run(None, feeds)[0][:, 0, :]
            vectors.append(cls / np.linalg.norm(cls, axis=1, keepdims=True))
        matrix = np.vstack(vectors).astype("<f4")
        if not np.isfinite(matrix).all():
            raise ValueError("Invalid vectors")
        return matrix


def build(encoder):
    docs, counts = snapshot()
    temp = DB.with_suffix(".building")
    db = sqlite3.connect(temp)
    try:
        db.executescript("""
        DROP TABLE IF EXISTS chunks;
        DROP TABLE IF EXISTS catalog;
        CREATE TABLE catalog(slug TEXT PRIMARY KEY,label TEXT,lookup TEXT);
        CREATE TABLE chunks(slug TEXT REFERENCES catalog,kind TEXT,body TEXT,
                            path TEXT,refs TEXT,embedding BLOB);
        """)
        for slug, label, keys, parts in docs:
            db.execute("INSERT INTO catalog VALUES(?,?,?)", (slug, label, json.dumps(keys)))
            for kind, text, path, refs in parts:
                db.execute("INSERT INTO chunks VALUES(?,?,?,?,?,NULL)",
                           (slug, kind, text, path, json.dumps(refs)))
        data = db.execute("SELECT rowid,body FROM chunks ORDER BY length(body),rowid").fetchall()
        vectors = encoder.encode([x[1] for x in data])
        db.executemany("UPDATE chunks SET embedding=? WHERE rowid=?",
                       [(v.tobytes(), item[0]) for item, v in zip(data, vectors)])
        db.commit()
        print(len(docs), counts, vectors.shape)
    finally:
        db.close()
    temp.replace(DB)


class Index:
    def __init__(self):
        db = sqlite3.connect(f"file:{DB}?mode=ro", uri=True)
        self.keys = [(slug, kind, key) for slug, keys in db.execute("SELECT slug,lookup FROM catalog")
                     for kind, key in json.loads(keys)]
        self.genera = {normalize(key).split()[0] for _, kind, key in self.keys if kind == "latin"}
        self.rows = db.execute("SELECT slug,kind,body,path,refs,embedding FROM chunks ORDER BY rowid").fetchall()
        db.close()
        self.embeddings = np.stack([np.frombuffer(x[5], dtype="<f4") for x in self.rows])
        self.exact = defaultdict(set)
        for slug, _, key in self.keys:
            self.exact[normalize(key)].add(slug)
        features = [Counter(terms(row[2])) for row in self.rows]
        avg = sum(sum(f.values()) for f in features) / len(features)
        df = Counter(t for f in features for t in f)
        self.postings = defaultdict(list)
        for i, freq in enumerate(features):
            k = 1.2 * (0.25 + 0.75 * sum(freq.values()) / avg)
            for term, count in freq.items():
                idf = math.log((len(features)+1) / (df[term]+0.5))
                self.postings[term].append((i, idf * count * 2.2 / (count+k)))

    def rank(self, query, vector):
        key = normalize(query)
        lexical = np.zeros(len(self.rows))
        for term in set(terms(query)):
            for i, weight in self.postings.get(term, ()):
                lexical[i] += weight
        dense = self.embeddings @ vector
        fused = np.zeros(len(self.rows))
        words = re.findall(r"[a-z]{4,}", key)
        named = any(word in self.genera for word in words)
        for scores, weight in ((lexical, 6 if named else 2), (dense, 1)):
            for rank, i in enumerate(np.argsort(-scores)[:40]):
                if scores[i] > 0:
                    fused[i] += weight / (12 + rank)
        exact = self.exact.get(key, set())
        for i, (slug, _, body, *_) in enumerate(self.rows):
            if slug in exact and key in normalize(body):
                fused[i] += 1
        result = {}
        for mode, scores in (("keyword", lexical), ("vector", dense), ("hybrid", fused)):
            seen = {}
            for i in np.argsort(-scores):
                slug = self.rows[i][0]
                if scores[i] <= 0 or len(seen) >= 5:
                    break
                seen.setdefault(slug, int(i))
            result[mode] = seen
        # Do not invent an identifier or return the nearest unrelated document.
        identifier = re.fullmatch(r"10\.\d+/.*|pmid\s*\d+", key)
        unknown = words and not any(w in self.postings for w in words)
        if not key or (not exact and (identifier or unknown or
                                      (dense.max() < 0.58 and lexical.max() < 8))):
            result["hybrid"] = {}
        if re.search(r"(?:什么|哪个|哪一?)(?:门|纲|目|科|属)|分类地位", key):
            for slug in list(result["hybrid"]):
                evidence = [i for i, row in enumerate(self.rows)
                            if row[0] == slug and row[1] == "taxonomy"]
                if evidence:
                    result["hybrid"][slug] = evidence[0]
                else:
                    del result["hybrid"][slug]
        return result

    def answer(self, query, vector):
        matches = self.rank(query, vector)["hybrid"]
        if not matches:
            return "公开资料中未找到足够依据。"
        _, kind, body, path, refs, _ = self.rows[next(iter(matches.values()))]
        heading = {"name": "名称", "paper": "文献", "taxonomy": "分类"}[kind]
        return "\n".join([heading + "：" + body, "https://test.we2ai.com" + path, *json.loads(refs)])


if __name__ == "__main__":
    encoder = Encoder()
    if sys.argv[1:] == ["build"]:
        build(encoder)
    elif len(sys.argv) > 1:
        question = " ".join(sys.argv[1:])
        print(Index().answer(question, encoder.encode([question])[0]))
    else:
        raise SystemExit("index.py build | <question>")

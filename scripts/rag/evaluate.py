import json
from collections import defaultdict
from time import perf_counter

import numpy as np

from index import Encoder, Index, ROOT, normalize

QUESTIONS = {
    "糙皮侧耳还叫什么名字": "pleurotus-ostreatus",
    "属于侧耳属的白腐真菌是哪一种": "pleurotus-ostreatus",
    "子囊菌里的出芽酵母叫什么": "saccharomyces-cerevisiae",
    "裂殖酵母纲的模式生物是哪个": "schizosaccharomyces-pombe",
    "旧名 Candida lipolytica 现在叫啥": "yarrowia-lipolytica",
    "文献中提到 Rhodosporidium toruloides 现在对应哪个条目": "rhodotorula-toruloides",
    "哪种古菌的模式株来自深海热液环境": "methanocaldococcus-jannaschii",
    "盐盒菌科的模式古菌是哪种": "haloferax-volcanii",
    "脉孢菌属的经典模式生物": "neurospora-crassa",
    "历史名称 Pichia pastoris 在这里对应谁": "komagataella-phaffii",
    "哪种根瘤菌包含宿主范围不同的共生型": "rhizobium-leguminosarum",
    "哪种菌的历史学名是 Lactobacillus plantarum": "lactiplantibacillus-plantarum",
}
NEGATIVE = ["PMID 999999999999", "10.99999/no-such-paper", "北京天气怎么样",
            "木星的卫星有几颗", "油画颜料价格", "虚构菌属 Qzzzzxy", "地铁运营时间",
            "Qxyznotfound imaginarytaxon", "二年残孔菌的股票代码", "平菇的火车票价格"]


HELD_OUT = {
    "哪一条酵母的资料提到不同工业株之间的差异": "saccharomyces-cerevisiae",
    "我记得叫糙皮侧耳，想查它的拉丁名": "pleurotus-ostreatus",
    "查一下曾用学名为 Candida lipolytica 的条目": "yarrowia-lipolytica",
    "哪条分类记录谈到与出芽酵母的演化差异": "schizosaccharomyces-pombe",
    "请查找盐盒菌科里与 DS2 相关的古菌": "haloferax-volcanii",
    "二年残孔菌属于什么科": "abortiporus-biennis",
    "什么酵母以前被称作 Pichia pastoris": "komagataella-phaffii",
    "找一下分类里写了热液和深海的条目": "methanocaldococcus-jannaschii",
}


def cases(index):
    grouped = {}
    for slug, kind, value in index.keys:
        key = normalize(value)
        if key not in grouped:
            grouped[key] = (kind, value, set())
        grouped[key][2].add(slug)
    yield from grouped.values()
    for kind, value, targets in grouped.values():
        if kind == "latin" and len(value.split()) == 2:
            typo = value[:-3] + value[-2] + value[-3] + value[-1]
            if normalize(typo) not in grouped:
                yield "typo", typo, targets
    for query, slug in QUESTIONS.items():
        if not any(row[0] == slug for row in index.rows):
            raise ValueError("Missing expected document " + slug)
        yield "question", query, {slug}
    for query, slug in HELD_OUT.items():
        yield "held_out", query, {slug}
    for query in NEGATIVE:
        yield "negative", query, set()


def evaluate():
    index = Index()
    encoder = Encoder()
    tests = list(cases(index))
    stats = defaultdict(list)
    timings = []
    with (ROOT / "results.jsonl").open("w") as out:
        for kind, query, targets in tests:
            started = perf_counter()
            vec = encoder.encode([query])[0]
            rankings = index.rank(query, vec)
            timings.append((perf_counter() - started) * 1000)
            result = dict(group=kind, query=query, expected=sorted(targets))
            for mode, ranking in rankings.items():
                rank = next((i for i, slug in enumerate(ranking, 1) if slug in targets), 0)
                stats[kind, mode].append([int(rank == 1), int(rank > 0),
                                          1/rank if rank else 0, int(not ranking)])
                result[mode] = list(ranking)
            result["response"] = index.answer(query, vec)
            if kind in ("doi", "pmid"):
                result["citation_ok"] = ("#evidence-" in result["response"] and
                                         normalize(query) in normalize(result["response"]))
            print(json.dumps(result, ensure_ascii=False), file=out)
    print("group / n / mode / Hit@1 / Hit@5 / MRR@5 / no result")
    for (kind, mode), values in stats.items():
        print(kind, len(values), mode, *np.mean(values, axis=0).round(4))
    print(len(tests), "queries, ms p50/p95:", np.percentile(timings, [50, 95]).round(2))


if __name__ == "__main__":
    evaluate()

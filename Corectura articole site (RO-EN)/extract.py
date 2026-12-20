"""python extract.py <first_en_file_exclusive> <prefix>
Builds batches for all EN articles sorted AFTER the given file name (exclusive).
Batch files: batches/<prefix>NNN.json"""
import os, sys, json
from pair import EN, RO, read, sasa, paras, h, all_pairs, OUT
after, prefix = sys.argv[1], sys.argv[2]
BD = os.path.join(OUT, "batches"); os.makedirs(BD, exist_ok=True)
LIMIT = 220_000
batches, cur, size = [], [], 0
for p in all_pairs():
    if p["en"] <= after: continue
    ep = paras(sasa(read(os.path.join(EN, p["en"]))))
    rp = paras(sasa(read(os.path.join(RO, p["ro"]))))
    item = dict(p, en_paras=ep, ro_paras=rp, en_hash=[h(x) for x in ep])
    n = sum(map(len, ep)) + sum(map(len, rp))
    if cur and size + n > LIMIT:
        batches.append(cur); cur, size = [], 0
    cur.append(item); size += n
if cur: batches.append(cur)
for i, b in enumerate(batches, 1):
    json.dump(b, open(os.path.join(BD, "%s%03d.json" % (prefix, i)), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(len(batches), "batches,", sum(map(len, batches)), "articles; first:", batches[0][0]["en"] if batches else None)

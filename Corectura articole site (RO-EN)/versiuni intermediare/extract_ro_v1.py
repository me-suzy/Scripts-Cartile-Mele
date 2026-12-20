"""RO-only pass: python extract_ro.py <last_en_file_inclusive> <prefix>
Batches the RO pages paired with EN files sorted <= the given EN name (old batches 1-72)."""
import os, sys, json
from pair import RO, read, sasa, paras, all_pairs, OUT
last, prefix = sys.argv[1], sys.argv[2]
BD = os.path.join(OUT, "batches"); os.makedirs(BD, exist_ok=True)
LIMIT = 160_000
batches, cur, size, seen = [], [], 0, set()
for p in all_pairs():
    if p["en"] > last or p["ro"] in seen: continue
    seen.add(p["ro"])
    rp = paras(sasa(read(os.path.join(RO, p["ro"]))))
    n = sum(map(len, rp))
    if cur and size + n > LIMIT:
        batches.append(cur); cur, size = [], 0
    cur.append({"ro": p["ro"], "en": p["en"], "ro_paras": rp}); size += n
if cur: batches.append(cur)
for i, b in enumerate(batches, 1):
    json.dump(b, open(os.path.join(BD, "%s%03d.json" % (prefix, i)), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(len(batches), "batches,", sum(map(len, batches)), "RO articles")

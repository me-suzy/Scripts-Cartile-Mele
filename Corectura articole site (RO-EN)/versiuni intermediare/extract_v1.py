"""Build work batches: each batch = list of articles with numbered EN and RO <p> paragraphs from SASA."""
import os, re, json, hashlib
from pair import EN, RO, read, sasa, paras, flag, OUT

BATCH_CHARS = 110_000
BD = os.path.join(OUT, "batches"); os.makedirs(BD, exist_ok=True)
pairs = json.load(open(os.path.join(OUT, "pairs.json"), encoding="utf-8"))

def h(s): return hashlib.md5(s.encode("utf-8")).hexdigest()

batches, cur, size = [], [], 0
for p in pairs:
    et = read(os.path.join(EN, p["en"])); rt = read(os.path.join(RO, p["ro"]))
    ep, rp = paras(sasa(et)), paras(sasa(rt))
    item = {"en": p["en"], "ro": p["ro"], "back_ok": p["back_ok"],
            "en_paras": ep, "ro_paras": rp, "en_hash": [h(x) for x in ep]}
    n = sum(map(len, ep)) + sum(map(len, rp))
    if cur and size + n > BATCH_CHARS * 2:
        batches.append(cur); cur, size = [], 0
    cur.append(item); size += n
if cur: batches.append(cur)

for i, b in enumerate(batches, 1):
    json.dump(b, open(os.path.join(BD, "batch_%03d.json" % i), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    # human/agent-readable view
    with open(os.path.join(BD, "batch_%03d.txt" % i), "w", encoding="utf-8") as f:
        for it in b:
            f.write("##### ARTICLE en=%s ro=%s%s\n" % (it["en"], it["ro"], "" if it["back_ok"] else "  [WARNING: RO page's EN flag points elsewhere]"))
            f.write("--- RO ---\n")
            for j, x in enumerate(it["ro_paras"]): f.write("R%d: %s\n" % (j, x.strip()))
            f.write("--- EN ---\n")
            for j, x in enumerate(it["en_paras"]): f.write("E%d: %s\n" % (j, x.strip()))
            f.write("\n")
print(len(batches), "batches")

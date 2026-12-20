"""Align EN <p class> with RO paragraph at same position (only when paragraph counts are equal).
python tagcheck.py        -> dry run report (writes tagcheck_report.json)
python tagcheck.py --fix  -> apply (backs up EN files)"""
import os, re, json, sys, shutil
from pair import EN, RO, read, sasa, paras, all_pairs, OUT, BACKUP_EN
sys.stdout.reconfigure(encoding="utf-8")
FIX = "--fix" in sys.argv
def ptag(p): return re.match(r"<p\b[^>]*>", p).group(0)
fixed = files = 0; unequal = []
for pr in all_pairs():
    epath = os.path.join(EN, pr["en"])
    raw = open(epath, "rb").read().decode("utf-8", errors="replace")
    s_raw = sasa(raw); s = s_raw.replace("\r\n", "\n")
    ep = paras(s); rp = paras(sasa(read(os.path.join(RO, pr["ro"]))))
    if len(ep) != len(rp): unequal.append((pr["en"], len(rp), len(ep))); continue
    new_s = s; n = 0
    for e, r in zip(ep, rp):
        if ptag(e) != ptag(r) and "text_obisnuit" in ptag(r) and "text_obisnuit" in ptag(e):
            ne = ptag(r) + e[len(ptag(e)):]
            if new_s.count(e) == 1: new_s = new_s.replace(e, ne, 1); n += 1
    if n:
        fixed += n; files += 1
        if FIX:
            b = os.path.join(BACKUP_EN, pr["en"])
            if not os.path.exists(b): shutil.copy2(epath, b)
            if "\r\n" in s_raw and s_raw.count("\n") == s_raw.count("\r\n"): new_s = new_s.replace("\n", "\r\n")
            open(epath, "wb").write(raw.replace(s_raw, new_s, 1).encode("utf-8"))
print("class mismatches: %d paragraphs in %d files %s" % (fixed, files, "(FIXED)" if FIX else "(dry run)"))
print("files with different paragraph counts (skipped):", len(unequal))
json.dump(unequal, open(os.path.join(OUT, "tagcheck_unequal.json"), "w", encoding="utf-8"), indent=0)

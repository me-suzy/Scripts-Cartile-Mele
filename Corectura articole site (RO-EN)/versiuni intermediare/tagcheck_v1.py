"""Final pass: make EN <p class> match the RO paragraph at the same position (only when paragraph counts match).
Also reports inner-tag structure differences (span/em/strong) for review.
python tagcheck.py          -> dry run report
python tagcheck.py --fix    -> fix <p class> mismatches (backs up first)"""
import os, re, json, sys, shutil
from pair import EN, RO, read, sasa, paras, OUT
sys.stdout.reconfigure(encoding="utf-8")
BACKUP = r"E:\Carte\BB\17 - Site Leadership\backup_en_inainte_de_corectura"
FIX = "--fix" in sys.argv
pairs = json.load(open(os.path.join(OUT, "pairs.json"), encoding="utf-8"))

def ptag(p): return re.match(r"<p\b[^>]*>", p).group(0)
def inner(p): return [re.sub(r"\s+", " ", x) for x in re.findall(r"<(?:span|em|strong|b|i)\b[^>]*>", p)]

cls_fixed = cls_files = 0; unequal = []; inner_diff = []
for pr in pairs:
    epath = os.path.join(EN, pr["en"])
    t = read(epath); s = sasa(t); ep = paras(s)
    rp = paras(sasa(read(os.path.join(RO, pr["ro"]))))
    if len(ep) != len(rp):
        unequal.append((pr["en"], len(rp), len(ep))); continue
    new_s = s; n = 0
    for e, r in zip(ep, rp):
        if ptag(e) != ptag(r):
            ne = ptag(r) + e[len(ptag(e)):]
            if new_s.count(e) == 1:
                new_s = new_s.replace(e, ne, 1); n += 1
            else:
                print("AMBIGUOUS", pr["en"], e[:60])
        if sorted(inner(e)) != sorted(inner(r)):
            inner_diff.append((pr["en"], r[:90], e[:90]))
    if n:
        cls_fixed += n; cls_files += 1
        print("class mismatch: %s  %d paragraphs" % (pr["en"], n))
        if FIX:
            b = os.path.join(BACKUP, pr["en"])
            if not os.path.exists(b): shutil.copy2(epath, b)
            raw = open(epath, "rb").read().decode("utf-8")
            open(epath, "wb").write(raw.replace(s, new_s, 1).encode("utf-8"))
print("\n<p class> mismatches: %d paragraphs in %d files %s" % (cls_fixed, cls_files, "(FIXED)" if FIX else "(dry run)"))
print("files with different paragraph counts (not auto-fixed): %d" % len(unequal))
print("paragraphs with different inner tags (span/em/strong): %d" % len(inner_diff))
json.dump({"unequal": unequal, "inner_diff": inner_diff}, open(os.path.join(OUT, "tagcheck_report.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)

"""Fix typos in RO html (inside SASA only).
python ro_fix.py <ro_file.html> "<old exact text>" "<new text>"
   -> replaces exactly one occurrence inside SASA-1..SASA-2 (fails if 0 or >1), backs up the file first.
Also: python ro_fix.py --batch <json file>  with [{"ro": "...html", "old": "...", "new": "..."}, ...]
Every change is appended to ro_fixes.log."""
import os, sys, json, shutil, re, datetime
RO = r"E:\Carte\BB\17 - Site Leadership\Principal\ro"
BACKUP = r"E:\Carte\BB\17 - Site Leadership\backup_ro_inainte_de_corectura"
LOG = os.path.join(os.path.dirname(os.path.abspath(__file__)), "ro_fixes.log")
os.makedirs(BACKUP, exist_ok=True)
sys.stdout.reconfigure(encoding="utf-8")

def fix(fn, old, new):
    p = os.path.join(RO, fn)
    if not os.path.exists(p): return "NO FILE"
    t = open(p, "rb").read().decode("utf-8")
    m = re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->", t, re.S)
    if not m: return "NO SASA"
    s = m.group(1)
    # tolerate CRLF in file
    s_n = s.replace("\r\n", "\n")
    c = s_n.count(old)
    if c != 1: return "found %d times - skipped" % c
    s_new = s_n.replace(old, new, 1)
    if "\r\n" in s and s.count("\n") == s.count("\r\n"): s_new = s_new.replace("\n", "\r\n")
    b = os.path.join(BACKUP, fn)
    if not os.path.exists(b): shutil.copy2(p, b)
    t2 = t[:m.start(1)] + s_new + t[m.end(1):]
    open(p, "wb").write(t2.encode("utf-8"))
    with open(LOG, "a", encoding="utf-8") as f:
        f.write("%s\t%s\t%s\t->\t%s\n" % (datetime.datetime.now().isoformat(timespec="seconds"), fn, old, new))
    return "OK"

if sys.argv[1] == "--batch":
    for x in json.load(open(sys.argv[2], encoding="utf-8")):
        print(x["ro"], "|", x["old"][:50], "->", x["new"][:50], ":", fix(x["ro"], x["old"], x["new"]))
else:
    print(fix(sys.argv[1], sys.argv[2], sys.argv[3]))

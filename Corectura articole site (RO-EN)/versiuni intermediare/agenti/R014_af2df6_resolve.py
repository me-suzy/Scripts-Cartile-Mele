"""Resolve placeholders in corrections/<batch>/*.html.json using original EN paragraphs.
@@E:k@@ -> k-th <em>...</em> (whole element) of the original paragraph
@@Q:k@@ -> k-th quoted segment (opening „ " “ or &quot; ... closing " ” or &quot;) of the original paragraph
Prints only counts, never the text."""
import json, os, re, sys
base = sys.argv[1]; batch = sys.argv[2]
items = {it["en"]: it for it in json.load(open(os.path.join(base, "batches", batch + ".json"), encoding="utf-8"))}
d = os.path.join(base, "corrections", batch)
QRE = re.compile(r'(?:„|“|"|&quot;|&bdquo;|&ldquo;).*?(?:”|"|&quot;|&rdquo;)', re.S)
for f in os.listdir(d):
    if not f.endswith(".html.json"): continue
    p = os.path.join(d, f); data = json.load(open(p, encoding="utf-8")); changed = 0
    it = items[f[:-5]]
    for k, v in data.items():
        if "@@" not in v: continue
        orig = it["en_paras"][int(k.lstrip("E"))]
        ems = re.findall(r"<em>.*?</em>", orig, re.S)
        qs = QRE.findall(orig)
        def rep(m):
            kind, n = m.group(1), int(m.group(2))
            src = ems if kind == "E" else qs
            if n > len(src): raise SystemExit(f"{f} {k}: {kind}{n} missing (have {len(src)})")
            return src[n - 1]
        data[k] = re.sub(r"@@([EQ]):(\d+)@@", rep, v); changed += 1
    if changed:
        json.dump(data, open(p, "w", encoding="utf-8"), ensure_ascii=False, indent=0)
        print(f, "resolved", changed)

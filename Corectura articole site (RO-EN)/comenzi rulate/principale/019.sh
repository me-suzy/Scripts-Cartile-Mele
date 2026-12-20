# 2026-11-21T06:55:52 | Replace duplicated E4 paragraph by position
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python - <<'PYEOF'
import json, re, os, shutil
from pair import EN, paras
fn="an-extension-of-the-gaze-captured-in-images.html"
new=json.load(open("corrections/batch_011/"+fn+".json",encoding="utf-8"))["E4"].strip()
p=os.path.join(EN,fn); t=open(p,"rb").read().decode("utf-8")
m=re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->",t,re.S)
ps=list(re.finditer(r"<p\b[^>]*>.*?</p>",m.group(1),re.S))
e4=ps[4]; print(e4.group(0)[:120]); print(ps[8].group(0)==e4.group(0))
start=m.start(1)+e4.start(); end=m.start(1)+e4.end()
b=os.path.join(r"E:\Carte\BB\17 - Site Leadership\backup_en_inainte_de_corectura",fn)
if not os.path.exists(b): shutil.copy2(p,b)
t=t[:start]+new+t[end:]
open(p,"wb").write(t.encode("utf-8")); print("OK", new[:120])
PYEOF

# 2026-12-03T07:01:47 | Manually apply duplicated E10 fix by position
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python - <<'PYEOF'
import json,re,os,shutil
from pair import EN,BACKUP_EN
fn="there-where-the-ancestors-are-resting.html"
new=json.load(open("corrections/R013/"+fn+".json",encoding="utf-8"))["E10"].strip()
p=os.path.join(EN,fn); t=open(p,"rb").read().decode("utf-8")
m=re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->",t,re.S)
ps=list(re.finditer(r"<p\b[^>]*>.*?</p>",m.group(1),re.S))
print(ps[5].group(0)==ps[10].group(0))
e=ps[10]; tag=re.match(r"<p\b[^>]*>",e.group(0)).group(0)
new=tag+new[len(re.match(r"<p\b[^>]*>",new).group(0)):]
b=os.path.join(BACKUP_EN,fn)
if not os.path.exists(b): shutil.copy2(p,b)
s=m.start(1)+e.start(); en=m.start(1)+e.end()
open(p,"wb").write((t[:s]+new+t[en:]).encode("utf-8")); print("done")
PYEOF

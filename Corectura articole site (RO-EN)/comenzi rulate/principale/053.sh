# 2026-11-26T01:16:21 | Apply skipped E14 keeping user's new class
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python - <<'PYEOF'
import json,re,os,shutil
from pair import EN,paras
fn="the-knowledge-that-money-cannot-buy.html"
new=json.load(open("corrections/batch_089/"+fn+".json",encoding="utf-8"))["E14"].strip()
p=os.path.join(EN,fn); t=open(p,"rb").read().decode("utf-8")
m=re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->",t,re.S)
ps=list(re.finditer(r"<p\b[^>]*>.*?</p>",m.group(1),re.S)); e=ps[14]
cur=e.group(0); curtag=re.match(r"<p\b[^>]*>",cur).group(0)
new2=curtag+new[len(re.match(r"<p\b[^>]*>",new).group(0)):]
print(cur[:150]); print(new2[:150])
b=os.path.join(r"E:\Carte\BB\17 - Site Leadership\backup_en_inainte_de_corectura",fn)
if not os.path.exists(b): shutil.copy2(p,b)
s=m.start(1)+e.start(); en=m.start(1)+e.end()
open(p,"wb").write((t[:s]+new2+t[en:]).encode("utf-8"))
PYEOF

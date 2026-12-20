export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E' > refx.txt
import docx,re,zipfile
from lxml import etree
exec(open('dump.py',encoding='utf8').read().split('for k,f')[0])
def X(e): return re.sub(r' (xmlns:\w+|w:rsid\w*|w14:\w+)="[^"]*"','',etree.tostring(e,encoding='unicode'))
ch=list(docx.Document(F['ref']).element.body)
for i in [0]+list(range(14,31)): print(i,X(ch[i])[:2300]);print()
for i,e in enumerate(ch):
  if '-1-' in ''.join(t.text or '' for t in e.iter(qn('w:t'))):
    for j in range(i-3,i+8): print(j,X(ch[j])[:1500]);print()
    break
E
wc -c refx.txt; head -c 27000 refx.txt

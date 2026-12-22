export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; grep -n "def ren" -A12 cal.py; cd b9; python - <<'E'
import docx,re
from docx.oxml.ns import qn
D=docx.Document('b9_orig.docx'); ch=list(D.element.body)
def T(e): return re.sub(r'\s+',' ',''.join((a.text or '') for a in e.iter() if a.tag==qn('w:t'))).strip()
for i in (183,1245,2226,3372,3781):
  print([(j,T(ch[j])[:40],'L' if ch[j].find('.//{urn:schemas-microsoft-com:vml}line') is not None else '') for j in range(i,i+70) if T(ch[j]) or ch[j].find('.//{urn:schemas-microsoft-com:vml}line') is not None][:4])
print([x.xml[-600:] for x in ch[4047].iter(qn('w:txbxContent'))][0])
for i in list(range(4140,4165))+list(range(4192,4202))+list(range(4245,4256))+list(range(0,4))+list(range(115,123)):
  e=ch[i]; print(i,e.tag[-3:],e.find('.//'+qn('w:jc')).get(qn('w:val')) if e.find('.//'+qn('w:jc')) is not None else '-', {a.get(qn('w:val')) for a in e.iter(qn('w:sz'))}, 'B' if e.find('.//'+qn('w:b')) is not None else '', T(e)[:60])
E

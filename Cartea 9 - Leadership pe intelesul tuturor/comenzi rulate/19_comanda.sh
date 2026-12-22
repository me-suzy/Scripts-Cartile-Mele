export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python - <<'E'
import docx,re
from docx.oxml.ns import qn
from lxml import etree
D=docx.Document('b9_orig.docx'); ch=list(D.element.body)
def T(e): return re.sub(r'\s+',' ',''.join((a.text or '') for a in e.iter() if a.tag==qn('w:t'))).strip()
print([T(x) for x in ch[4047].iter(qn('w:txbxContent'))], [T(x) for x in ch[393].iter(qn('w:txbxContent'))])
for i in list(range(4150,4162))+list(range(4192,4202))+list(range(4245,4256))+list(range(0,4))+list(range(115,123))+[4290,len(ch)-3,len(ch)-2]:
  if i>=len(ch): continue
  e=ch[i]; print(i,e.tag[-3:],e.find('.//'+qn('w:jc')).get(qn('w:val')) if e.find('.//'+qn('w:jc')) is not None else '-', {a.get(qn('w:val')) for a in e.iter(qn('w:sz'))}, 'B' if e.find('.//'+qn('w:b')) is not None else '', T(e)[:60])
print(len(ch))
E

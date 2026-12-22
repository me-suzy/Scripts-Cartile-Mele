export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python - <<'E'
import docx,re
from docx.oxml.ns import qn
D=docx.Document('b9_orig.docx'); body=D.element.body; ch=list(body)
def T(e):
  return re.sub(r'\s+',' ',''.join((a.text or '') for a in e.iter() if a.tag==qn('w:t'))).strip()
def tb(e):
  return [T(x) for x in e.iter(qn('w:txbxContent'))]
VS='{urn:schemas-microsoft-com:vml}'
for i,e in enumerate(ch[:330]):
  t=T(e); kinds=sorted({x.tag.split('}')[1] for x in e.iter() if isinstance(x.tag,str) and x.tag.startswith(VS)})
  dr=len(list(e.iter(qn('w:drawing'))))
  if t or kinds or dr:
    print(i,e.tag[-3:],kinds,dr,tb(e)[:2],'|',t[:90])
E

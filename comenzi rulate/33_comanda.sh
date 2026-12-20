export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
import docx,fitz,re
from build import F,T,qn
from sheet import sheet
ch=list(docx.Document(F['b10']).element.body)
for a,b in((418,426),(1530,1552)):
  for i in range(a,b):
    r=[(c.tag.split('}')[1],c.get('id'),re.findall(r'margin-(left|top):(-?[\d.]+)',c.get('style')or'')) for p in ch[i].iter(qn('w:pict')) for c in p if 'shapetype' not in c.tag]
    if r or ch[i].find('.//'+qn('w:drawing')) is not None: print(i,T(ch[i])[:80],r)
sheet('b10_n.pdf',[39,140,138],'m.png',3,75)
E

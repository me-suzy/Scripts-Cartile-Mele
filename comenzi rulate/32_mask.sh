export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; cat > mask.py <<'E'
import fitz,sys
def mask(pdf):
  P=fitz.open(pdf); out=[]
  for n,p in enumerate(P):
    if n<3: continue
    W=p.get_text('words'); R=[]
    for d in p.get_drawings():
      r=d['rect']
      if d.get('fill') and min(d['fill'])>.98 and 10<r.width<60 and 10<r.height<60: R.append(r)
    for i,r in enumerate(R):
      h=[w[4] for w in W if min(w[2],r.x1)-max(w[0],r.x0)>1.5 and min(w[3],r.y1)-max(w[1],r.y0)>4]
      if h: out.append((n+1,[round(v) for v in r],h))
  return out
if __name__=='__main__':
  for f in sys.argv[1:]:
    m=mask(f); print(f,len(m)); [print('  ',x) for x in m]
E
python mask.py b10_orig.pdf b10_n.pdf b11_orig.pdf b11_n.pdf
python - <<'E'
import fitz,docx
from build import F,T,qn
from sheet import sheet
P=fitz.open('b10_orig.pdf')
L=[i for i in range(P.page_count) if P[i].get_images() and any(w in ' '.join(P[i].get_text().split()) for w in('A fi un bun lider','Performerii de vârf au o','Expuneți-vă ideile'))]
print(L); sheet('b10_orig.pdf',L[:4],'s10o.png',4,60)
ch=list(docx.Document(F['b10']).element.body)
import re
from lxml import etree
for i in(700,705,706,707,708,859,860,861,862,1164):
  e=ch[i]; print(i,T(e)[:60],[ (c.tag.split('}')[1],(c.get('style')or'')[:140]) for p in e.iter(qn('w:pict')) for c in p if 'shapetype' not in c.tag],[ (x.tag.split('}')[1]) for x in e.iter() if isinstance(x.tag,str) and 'wrap' in x.tag])
E

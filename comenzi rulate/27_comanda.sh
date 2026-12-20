cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
import fitz,json
from sheet import sheet
for k in('b10','b11'):
  P=fitz.open(k+'_n.pdf'); L=[i for i in range(3,P.page_count) if P[i].get_images()]; print(k,len(L))
  for n in range(0,len(L),28): sheet(k+'_n.pdf',L[n:n+28],f'{k}_c{n//28}.png',7,44)
for k in('b10','b11','b13','b20'):
  pg=sorted(json.load(open(k+'.json'))[1].values()); sheet(k+'_n.pdf',[p-1 for p in pg],k+'_h.png',9,34)
for k in('b13','b20'): 
  P=fitz.open(k+'_n.pdf'); sheet(k+'_n.pdf',[P.page_count-3,P.page_count-2,P.page_count-1,5,6],k+'_e.png',5,50)
E
ls b1?_c*

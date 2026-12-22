export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; rm -f b9.json; python - <<'E'
import win32com.client as w,fitz
from fin9 import *
a=w.DispatchEx('Word.Application'); a.DisplayAlerts=0
try:
  toc,info,rep,fx=build({},{},'b9_n.docx'); pg=ren(a,'b9_n.docx','b9_n.pdf')
finally: a.Quit()
L=lines('b9_n.pdf'); json.dump([{},pg],open('b9_p0.json','w'))
for nk,t in info:
  cp=pg.get('Capitol_'+nk) if nk!='solo' else None
  f=find(L,t,[cp] if cp else range(1,40)); print(nk,cp,[ (p,round(y)) for p,y in f][:3],t[:30])
print(fitz.open('b9_n.pdf').page_count)
E

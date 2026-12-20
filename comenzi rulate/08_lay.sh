export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; cat > lay.py <<'E'
import re,sys
# headings candidates: nonempty after >=3 empties, or bold short
for k in sys.argv[1:]:
  print('=====',k); gap=0
  for l in open(k+'.txt',encoding='utf8'):
    if l.startswith('SEC'): continue
    i,t,st,jc,sz,b,fl,x=l.rstrip('\n').split('|',7)
    xs=x.replace('\\t','').strip()
    if not xs and 'pict' not in fl and 'drawing' not in fl and t=='p': gap+=1; continue
    if gap>=4 or 'pict' in fl or 'drawing' in fl or 'bookmarkStart' in fl or (b and len(xs)<90) or t!='p' : print(i,t,'g%d'%gap,sz,b,fl.replace('lastRenderedPageBreak','LR'),'|',xs[:75])
    gap=0
E
python lay.py b20 | head -330

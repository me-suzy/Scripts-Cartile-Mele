export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python - <<'E'
import fitz,re
o=fitz.open('orig.pdf'); f=fitz.open('final_w.pdf'); v=fitz.open('vi_w.pdf')
def k(p): return ' '.join(p.get_text().split())
fo=[k(p) for p in f]; vo=[k(p) for p in v]
for i,p in enumerate(o):
  t=k(p); s=t[40:120]
  a=[j+1 for j,x in enumerate(fo) if s and s in x]; b=[j+1 for j,x in enumerate(vo) if s and s in x]
  if i<12 or i%20==0 or i>246: print(i+1,'final',a[:3],'vi',b[:3],'|',t[:70])
print(o.metadata)
for i in range(253):
  if not o[i].get_text().strip(): print('fara text',i+1, len(o[i].get_images()))
E

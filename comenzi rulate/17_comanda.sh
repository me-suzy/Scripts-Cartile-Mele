export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
import docx,re
exec(open('dump.py',encoding='utf8').read().split('for k,f')[0])
P={'b20':'AM_','b10':'MG_','b11':'PC_','b13':'LP_'}
def T(e): return ''.join((a.text or '') if a.tag==qn('w:t') else ' ' if a.tag in(qn('w:tab'),qn('w:br')) and a.getparent().tag==qn('w:r') else '' for a in e.iter())
for k in P:
  ch=list(docx.Document(F[k]).element.body)
  print('####',k)
  from docx.oxml.ns import nsmap
  an={h.get(qn('w:anchor')) for e in ch for h in e.iter(qn('w:hyperlink'))}; print('anchors',an)
  for i,e in enumerate(ch):
    bm=[b.get(qn('w:name')) for b in e.iter(qn('w:bookmarkStart'))]
    if not any(b.startswith(P[k]) for b in bm): 
      if bm: print('  other bm',i,bm)
      continue
    out=[];g=0
    for j in range(i,i+32):
      x=T(ch[j]).strip(); pic=[c.tag.split('}')[1] for p in ch[j].iter(qn('w:pict')) for c in p if c.tag.split('}')[1]!='shapetype']; fn=ch[j].find('.//'+qn('w:footnoteReference')) is not None
      if x or pic or fn or ch[j].tag!=qn('w:p'): out.append((j-i,g,x[:60],pic,'FN' if fn else '')) ; g=0
      else: g+=1
      if len(x)>95 and j>i+3: break
    print(i,bm,out)
E

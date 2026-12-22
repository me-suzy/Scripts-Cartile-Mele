cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python - <<'E'
s=open('build9.py',encoding='utf8').read()
a="""  starts=[h[0] for h in heads]+[N-1]
"""
b="""  starts=[h[0] for h in heads]+[N-1]
  # linia de inchidere a casetei de la final de capitol ramane cu ultimul rand al casetei (fara pagina cu linia singura)
  from docx.text.paragraph import Paragraph as _P
  closers=0
  for i,e in enumerate(ch):
    if not isline(e): continue
    j=i+1
    while j<N and empty(ch[j]): j+=1
    if j not in starts: continue
    k=i-1
    while k>0 and empty(ch[k]): _P(ch[k],None).paragraph_format.keep_with_next=True; k-=1
    if T(ch[k]): _P(ch[k],None).paragraph_format.keep_with_next=True; closers+=1
"""
assert a in s; s=s.replace(a,b,1)
s=s.replace("d.save(out); rep.append(('sub',subfix))","d.save(out); rep.append(('sub',subfix)); rep.append(('casete',closers))")
open('build9.py','w',encoding='utf8').write(s)
E
export PYTHONIOENCODING=utf8; python fin9.py && python check9.py 2>&1 | head -8

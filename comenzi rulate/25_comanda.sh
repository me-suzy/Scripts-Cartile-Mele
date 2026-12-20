export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
s=open('build.py',encoding='utf8').read()
s=s.replace("rule(0,160 if ep else 0,1)","rule(0,240 if ep else 0,1)")
s=s.replace("desc=f'{qt} – {ep[-1]}'","desc=f'{qt} –\\u00a0'+ep[-1].replace(' ','\\u00a0')")
s=s.replace("220 if t['desc'] or 1 else 120","160 if k=='b20' else 220")
s=s.replace("w:bottom=\"1200\" w:left=\"1440\"","w:bottom=\"1100\" w:left=\"1440\"")
s=s.replace("  # front matter removal","""  # subheadings: keep with following text, breathing space above
  from docx.text.paragraph import Paragraph
  subfix=0; L=[e for e in body if e.tag==qn('w:p')]
  def isb(p):
    tx=T(p)
    if not tx or len(tx)>=140 or p.find('.//'+qn('w:hyperlink')) is not None or p.find('.//'+qn('w:jc')) is not None and p.find('.//'+qn('w:jc')).get(qn('w:val'))=='center': return False
    rs=[r for r in p.iter(qn('w:r')) if ''.join(t.text or '' for t in r.findall(qn('w:t'))).strip()]
    return bool(rs) and p.find('.//'+qn('w:pict')) is None and all(r.find(qn('w:rPr')+'/'+qn('w:b')) is not None for r in rs)
  s0=[n for n,e in enumerate(L) if e.find('.//'+qn('w:bookmarkStart')) is not None][0]
  for n in range(s0,len(L)-2):
    if isb(L[n]) and T(L[n])!='Neculai Fântânaru':
      f=Paragraph(L[n],None).paragraph_format; f.keep_with_next=True
      if empty(L[n+1]): Paragraph(L[n+1],None).paragraph_format.keep_with_next=True
      pv=L[n-1]
      if T(pv) and not isb(pv) and L[n].getprevious() is pv: f.space_before=docx.shared.Pt(18); subfix+=1
  # front matter removal""")
s=s.replace("return toc,info,rep,fixed","rep.append(('sub',subfix)); return toc,info,rep,fixed")
open('build.py','w',encoding='utf8').write(s)
E
time (for k in b20 b10 b11 b13; do python tune3.py $k > $k.log 2>&1 & done; wait); grep -v Biblio b??.log

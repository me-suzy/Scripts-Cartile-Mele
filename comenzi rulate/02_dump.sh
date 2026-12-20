S="$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; mkdir -p "$S"; cd "$S"
cat > dump.py <<'E'
import docx,sys,re
from docx.oxml.ns import qn
B='E:/Carte/BB/++++carti scrise de bebe/'
F={'ref':B+'GATA - CELE 63 de calitati ale liderului/Final Corectat V2 GPT-5.5 - CARTE FINALA.docx','prev':B+'GATA - CELE 63 de calitati ale liderului/Final Corectat V2 GPT-5.5.docx',
'b20':B+'20 - Atingerea maestrului/++Atingerea maestrului - corectat.docx','b10':B+'10 - Leadership - Magia Maiestriei - 13 Octombrie 2009 - Final/++Leadership - Magia maiestriei - corectat.docx',
'b11':B+'11 - Performanta in conducere - 4 Iunie 2009/++Performanta in conducere - corectat.docx','b13':B+'13 - Leadership Puzzle - 8 iunie 2009/++Leadership Puzzle - corectat.docx'}
for k,f in F.items():
  d=docx.Document(f); o=open(k+'.txt','w',encoding='utf8')
  for i,s in enumerate(d.sections): o.write(f'SEC{i} {s.page_width.pt}x{s.page_height.pt} L{s.left_margin.pt} R{s.right_margin.pt} T{s.top_margin.pt} B{s.bottom_margin.pt} type{s.start_type} H={[p.text for p in s.header.paragraphs]} F={[p.text for p in s.footer.paragraphs]} title={s.different_first_page_header_footer}\n')
  ch=list(d.element.body)
  for i,e in enumerate(ch):
    t=e.tag.split('}')[1]
    x=''.join(a.text or '' if a.tag==qn('w:t') else '\\t' if a.tag==qn('w:tab') and a.getparent().tag==qn('w:r') else '' for a in e.iter())
    st=e.find('.//'+qn('w:pStyle')); jc=e.find('.//'+qn('w:jc')); sz={a.get(qn('w:val')) for a in e.iter(qn('w:sz'))}
    r=e.findall('.//'+qn('w:r')); b=any(a.find('.//'+qn('w:b')) is not None for a in r)
    fl=[n for n in ('drawing','pict','br','sectPr','hyperlink','instrText','bookmarkStart','pageBreakBefore','object','lastRenderedPageBreak') if e.find('.//'+qn('w:'+n)) is not None]
    o.write(f"{i}|{t}|{st.get(qn('w:val')) if st is not None else '-'}|{jc.get(qn('w:val')) if jc is not None else '-'}|{','.join(sorted(sz))}|{'B' if b else ''}|{' '.join(fl)}|{x[:130]}\n")
  print(k,len(ch),len(d.sections),len(d.tables),len(d.inline_shapes))
E
python dump.py; head -c 9000 ref.txt; grep -n "Heading\|Titlu\|^SEC" ref.txt | head -90 | cut -c1-220

export PYTHONIOENCODING=utf8; S="$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; cd "$S/b9"; python - <<'E'
import docx,zipfile,re,collections
D=docx.Document('final.docx'); x=zipfile.ZipFile('final.docx').read('word/document.xml').decode()
s=D.sections[0]; print('page',s.page_width.pt,s.page_height.pt,'marg',s.top_margin.pt,s.bottom_margin.pt,s.left_margin.pt,s.right_margin.pt,'hdr',s.header_distance.pt, 'diffFirst',s.different_first_page_header_footer)
print('header xml', [p.text for p in s.header.paragraphs], len(s.header._element.xml), 'footer',[p.text for p in s.footer.paragraphs], s.footer._element.xml.count('PAGE'))
print({t:x.count(t) for t in ['<w:hyperlink','<w:drawing','<w:pict','<v:shape ','<v:line','<v:rect','<v:textbox','<w:txbxContent','<w:br w:type="page"','<w:lastRenderedPageBreak','pageBreakBefore','<w:footnoteReference','<w:tbl>','<w:bookmarkStart','<w:fldSimple','<w:instrText']})
print(re.findall(r'<w:instrText[^>]*>([^<]*)',x)[:20])
print(collections.Counter(re.findall(r'<v:(\w+) ',x)))
st=collections.Counter(p.style.name for p in D.paragraphs); print(st)
for i,p in enumerate(D.paragraphs[:140]):
  t=p.text.strip(); r=p.runs
  fs=[(rr.font.size.pt if rr.font.size else None, rr.font.bold, rr.font.name) for rr in r[:1]]
  pb='PB' if 'w:type="page"' in p._p.xml else ''
  if t or pb: print(i,pb,p.style.name,p.alignment,fs,'|',t[:80])
E

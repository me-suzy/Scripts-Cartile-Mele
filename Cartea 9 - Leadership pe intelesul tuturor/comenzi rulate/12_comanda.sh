export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python - <<'E'
import docx,zipfile,re,collections
D=docx.Document('b9_orig.docx'); z=zipfile.ZipFile('b9_orig.docx'); x=z.read('word/document.xml').decode()
for s in D.sections: print('page',s.page_width.pt,s.page_height.pt,'marg',s.top_margin.pt,s.bottom_margin.pt,s.left_margin.pt,s.right_margin.pt,'diffFirst',s.different_first_page_header_footer)
s=D.sections[0]
print('header', [p.text for p in s.header.paragraphs], 'footer',[p.text for p in s.footer.paragraphs], s.footer._element.xml.count('PAGE'), s.header._element.xml.count('pict'), s.header._element.xml.count('drawing'))
print({t:x.count(t) for t in ['<w:hyperlink','<w:drawing','<w:pict','<v:textbox','<w:br w:type="page"','pageBreakBefore','<w:footnoteReference','<w:tbl>','<w:bookmarkStart','<w:fldSimple','<w:instrText','<w:sectPr']})
print(re.findall(r'<w:instrText[^>]*>([^<]*)',x)[:20])
print(collections.Counter(re.findall(r'<v:(\w+) ',x)))
print(collections.Counter(p.style.name for p in D.paragraphs))
print([n for n in z.namelist() if 'media' in n][:20])
for i,p in enumerate(D.paragraphs[:120]):
  t=p.text.strip(); r=p.runs
  fs=[(rr.font.size.pt if rr.font.size else None, rr.font.bold, rr.font.name) for rr in r[:1]]
  pb='PB' if 'w:type="page"' in p._p.xml else ''
  if t or pb: print(i,pb,p.style.name,p.alignment,fs,'|',t[:80])
E

export PYTHONIOENCODING=utf8; S="$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; mkdir -p "$S/b9"; cd "$S/b9"; B="E:/Carte/BB/++++carti scrise de bebe/GATA - 9 - Leadership - Pe intelesul tuturor - 1 Martie 2009"
cp "$B/FINAL.docx" final.doc; cp "$B/Vi se pare ca este greu.docx" vi.doc; cp "$B/Fantanaru, Neculai - Leadership pe intelesul tuturor (carte).pdf" orig.pdf
python - "$(pwd -W)" <<'E'
import win32com.client,sys,os,fitz
d=sys.argv[1]; w=win32com.client.DispatchEx('Word.Application'); w.Visible=False; w.DisplayAlerts=0
try:
  for n in('final','vi'):
    doc=w.Documents.Open(os.path.join(d,n+'.doc'),ReadOnly=True,AddToRecentFiles=False)
    doc.SaveAs2(os.path.join(d,n+'.docx'),FileFormat=16); doc.ExportAsFixedFormat(os.path.join(d,n+'_w.pdf'),17)
    print(n,doc.ComputeStatistics(2),doc.Sections.Count,doc.Hyperlinks.Count,doc.Fields.Count,doc.Shapes.Count,doc.InlineShapes.Count); doc.Close(0)
finally: w.Quit()
o=fitz.open('orig.pdf')
for n in('final','vi'):
  p=fitz.open(n+'_w.pdf'); same=sum(1 for i in range(min(len(o),len(p))) if o[i].get_text().split()==p[i].get_text().split())
  print(n,len(p),'pagini identice ca text',same, [w for w in fitz.open(n+'_w.pdf')[0].rect])
E

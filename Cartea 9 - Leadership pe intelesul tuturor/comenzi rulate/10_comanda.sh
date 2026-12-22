export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python -c "
import olefile
for f in ('final.doc','final.docx','vi.doc'):
  o=olefile.OleFileIO(f); print(f,[ '/'.join(s) for s in o.listdir()][:12])
" 2>&1 | head; python - "$(pwd -W)" <<'E'
import win32com.client,sys,os
d=sys.argv[1]; w=win32com.client.DispatchEx('Word.Application'); w.Visible=False; w.DisplayAlerts=0
try:
  doc=w.Documents.Open(os.path.join(d,'final.doc'),ReadOnly=True,AddToRecentFiles=False)
  print('fmt',doc.SaveFormat,'pwd',doc.HasPassword,'wr',doc.WriteReserved,'prot',doc.ProtectionType)
  doc.SaveAs2(os.path.join(d,'f2.docx'),FileFormat=12); doc.Close(0)
finally: w.Quit()
E
head -c 4 f2.docx | xxd

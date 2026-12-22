export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; rm -f f2.docx final.docx vi.docx; python - "$(pwd -W)" <<'E'
import win32com.client,sys,os
d=sys.argv[1]; w=win32com.client.DispatchEx('Word.Application'); w.Visible=False; w.DisplayAlerts=0
try:
  doc=w.Documents.Open(os.path.join(d,'final.doc'),ReadOnly=True,AddToRecentFiles=False)
  doc.Password=''; doc.SaveAs2(os.path.join(d,'b9_orig.docx'),FileFormat=12); print(doc.HasPassword); doc.Close(0)
finally: w.Quit()
E
head -c 4 b9_orig.docx | xxd

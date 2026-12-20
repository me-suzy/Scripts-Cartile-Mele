import sys,os,shutil,win32com.client as w
def topdf(pairs):
  a=w.DispatchEx('Word.Application'); a.Visible=False; a.DisplayAlerts=0
  try:
    for s,o in pairs:
      d=a.Documents.Open(os.path.abspath(s),False,True,False); d.ExportAsFixedFormat(os.path.abspath(o),17); print(s,d.ComputeStatistics(2)); d.Close(False)
  finally: a.Quit()
if __name__=='__main__':
  exec(open('dump.py',encoding='utf8').read().split('for k,f')[0])
  P=[]
  for k in ('b20','b10','b11','b13'): shutil.copy(F[k],k+'_orig.docx'); P.append((k+'_orig.docx',k+'_orig.pdf'))
  for k in ('b10','b11'):
    shutil.copy(os.path.dirname(F[k])+'/Cuprins.doc',k+'_cup.doc'); P.append((k+'_cup.doc',k+'_cup.pdf'))
  topdf(P)

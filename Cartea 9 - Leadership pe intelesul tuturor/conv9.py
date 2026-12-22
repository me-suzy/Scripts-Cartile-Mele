# Pasul 1: FINAL.docx din folderul cartii este de fapt un document Word vechi (.doc), protejat cu parola.
# Scriptul iti cere parola (o scrii tu; nu se salveaza nicaieri) si face copia de lucru b9_orig.docx
# (format .docx nou, fara parola) langa script. Originalul nu este modificat: se lucreaza pe o copie
# final.doc, pentru ca Word refuza fisierul vechi cu extensia .docx.
import os,sys,shutil,getpass,threading,win32com.client as w
CARTE='E:/Carte/BB/++++carti scrise de bebe/GATA - 9 - Leadership - Pe intelesul tuturor - 1 Martie 2009'
here=os.path.dirname(os.path.abspath(__file__)); out=os.path.join(here,'b9_orig.docx'); tmp=os.path.join(here,'final.doc')
pw=getpass.getpass('Parola pentru FINAL.docx (Enter daca nu cere): ')
shutil.copyfile(CARTE+'/FINAL.docx',tmp)
a=w.DispatchEx('Word.Application'); a.Visible=False; a.DisplayAlerts=0
def dog():  # daca Word asteapta o parola gresita sau lipsa, opreste-l dupa 2 minute
  import time,subprocess; time.sleep(120); print('Word nu a deschis documentul (parola gresita?).',flush=True)
  try: a.Quit(0)
  except Exception: pass
  os._exit(2)
threading.Thread(target=dog,daemon=True).start()
try:
  d=a.Documents.Open(tmp,False,True,False,PasswordDocument=pw)
  d.Password=''; d.SaveAs2(out,FileFormat=12); d.Close(False); print('scris',out)
finally:
  a.Quit(); os.remove(tmp)

import fitz,sys
from PIL import Image
def sheet(pdf,pages,out,cols=6,dpi=50):
  p=fitz.open(pdf);ims=[]
  for i in pages:
    if i<p.page_count:
      x=p[i].get_pixmap(dpi=dpi);ims.append(Image.frombytes('RGB',(x.width,x.height),x.samples))
  w=max(i.width for i in ims)+6;h=max(i.height for i in ims)+6
  s=Image.new('RGB',(w*cols,h*((len(ims)-1)//cols+1)),'gray')
  for n,i in enumerate(ims): s.paste(i,(n%cols*w,n//cols*h))
  s.save(out)
if __name__=='__main__': sheet(sys.argv[1],eval(sys.argv[2]),sys.argv[3],int(sys.argv[4]),int(sys.argv[5]))

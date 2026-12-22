cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python - <<'E'
s=open('build9.py',encoding='utf8').read()
a="""      title=SPEC[T(el)][1]; nk=SPEC[T(el)][0]; ep=None; j=i+1
    while empty(ch[j]): j+=1"""
b="""      title=SPEC[T(el)][1]; nk=SPEC[T(el)][0]; ep=None; j=i+1
    while empty(ch[j]) or (not ep and isline(ch[j])): j+=1"""
assert a in s; s=s.replace(a,b)
a="    h=gaps.get(nk,60.0)"; assert a in s; s=s.replace(a,"    h=gaps.get(nk,60.0) if ep else 40.0")
a="""      if empty(L[n+1]): Paragraph(L[n+1],None).paragraph_format.keep_with_next=True"""
b="""      m=n+1
      while m<len(L) and empty(L[m]): Paragraph(L[m],None).paragraph_format.keep_with_next=True; m+=1"""
assert a in s; s=s.replace(a,b)
open('build9.py','w',encoding='utf8').write(s)
f=open('fin9.py',encoding='utf8').read()
a="        if nk=='solo': continue\n"; assert a in f; f=f.replace(a,"        if not nk[0].isdigit(): continue\n")
a="V=max(ys[k]-G(k)+14 for k in ys if not k[0].isdigit() and k!='solo'); "; assert a in f; f=f.replace(a,"V=0; ")
open('fin9.py','w',encoding='utf8').write(f)
import json; g,p=json.load(open('b9.json')); g={k:v for k,v in g.items() if k[0].isdigit()}; json.dump([g,p],open('b9.json','w'))
E
export PYTHONIOENCODING=utf8; python fin9.py

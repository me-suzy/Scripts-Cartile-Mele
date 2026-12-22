cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python - <<'E'
s=open('build9.py',encoding='utf8').read()
s=s.replace("info.append((nk,T(ch[q0])[:60])); first=False","info.append((nk,next(T(x) for x in ch[q0:] if T(x))[:60])); first=False")
open('build9.py','w',encoding='utf8').write(s)
f=open('fin9.py',encoding='utf8').read()
f=f.replace("""  return [(p,y) for p,y,s in L if p in pg and s and (s.startswith(t) or (len(s)>8 and t.startswith(s)))]""","""  a=[(p,y) for p,y,s in L if p in pg and s and s.startswith(t)]
  return a or [(p,y) for p,y,s in L if p in pg and len(s)>8 and t.startswith(s)]""")
f=f.replace("U=max(num); V=max(oth); big=0","G=lambda k:gaps.get(k,60.0)\n      U=max(ys[k]-G(k)+14 for k in ys if k[0].isdigit()); V=max(ys[k]-G(k)+14 for k in ys if not k[0].isdigit() and k!='solo'); big=0")
open('fin9.py','w',encoding='utf8').write(f)
E
grep -n "U=max\|a or\|next(T" fin9.py build9.py; rm -f b9.json; export PYTHONIOENCODING=utf8; time python fin9.py

python - <<'E'
import re,sys
sys.stdout.reconfigure(encoding='utf8')
t=open(r'C:\Users\necul\.claude\projects\E--Carte-BB-----carti-scrise-de-bebe\eb25587a-7bef-4264-a4a6-c28b9c1685b5\tool-results\bewq0wljs.txt',encoding='utf8').read()
a,b=t.split('#### b13')
for l in a.split('\n')[30:]: print(re.sub(r"'(.{75}).*'(, \[)",r"'\1…'\2",l).strip().replace(', [], \'\'',''))
print('#### b13');print(b[:9500])
E

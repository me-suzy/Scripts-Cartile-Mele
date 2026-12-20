# 2026-11-26T06:16:19 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106; ls corrections/batch_106 2>/dev/null

# 2026-11-26T06:16:22 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && mkdir -p corrections/batch_106 && python show.py batch_106 0

# 2026-11-26T06:16:37 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 1

# 2026-11-26T06:17:11 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 2

# 2026-11-26T06:17:35 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 3

# 2026-11-26T06:18:01 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 4

# 2026-11-26T06:18:22 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 5

# 2026-11-26T06:18:45 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 6

# 2026-11-26T06:19:14 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 7

# 2026-11-26T06:19:18 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && echo '{}' > corrections/batch_106/the-prophecy-of-the-desert-fortune-teller.html.json && python show.py batch_106 8

# 2026-11-26T06:19:50 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 9

# 2026-11-26T11:29:33 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 10

# 2026-11-26T11:30:04 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 11

# 2026-11-26T11:30:28 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 12

# 2026-11-26T11:30:49 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 13

# 2026-11-26T11:31:33 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python apply.py batch_106 2>&1 | tail -40

# 2026-11-26T11:31:37 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python ro_fix.py --batch corrections/batch_106/ro_fixes.json 2>&1 | grep -v -i "found 1 time" | tail -30; python ro_fix.py --batch corrections/batch_106/ro_fixes.json 2>&1 | wc -l

# 2026-11-26T11:31:47 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && grep -c "Silvestri\|odinioară, doar" "$(python -c "print('')")" 2>/dev/null; python ro_fix.py --batch corrections/batch_106/ro_fixes.json 2>&1 | grep -v ": OK" | head

# 2026-11-26T11:31:53 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python - <<'EOF'
import json,subprocess
fx=json.load(open('corrections/batch_106/ro_fixes.json',encoding='utf-8'))
out={}
for i in range(14):
    out[i]=subprocess.run(['python','show.py','batch_106',str(i)],capture_output=True).stdout.decode('utf-8','replace')
allt='\n'.join(out.values())
for f in fx:
    if f['new'] not in allt: print('MISSING',f)
print('checked',len(fx))
EOF

# 2026-11-26T11:32:00 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && PYTHONIOENCODING=utf-8 python - <<'EOF'
import json,subprocess,os
env=dict(os.environ,PYTHONIOENCODING='utf-8')
fx=json.load(open('corrections/batch_106/ro_fixes.json',encoding='utf-8'))
allt=''.join(subprocess.run(['python','show.py','batch_106',str(i)],capture_output=True,env=env).stdout.decode('utf-8','replace') for i in range(14))
import html
allt2=html.unescape(allt)
for f in fx:
    if f['new'] not in allt and f['new'] not in allt2: print('MISSING',f['ro'],f['new'])
print('checked',len(fx))
EOF

# 2026-11-26T11:32:06 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_106 12 | grep -o "Artur Sil[^ ]*"; python show.py batch_106 13 | grep -o "Așa cum un cancer[a-z]*"

# 2026-11-26T11:32:10 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && head -40 ro_fix.py; grep -n "RO\|ro_dir\|path" show.py | head

# 2026-11-26T11:32:14 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && grep -c -F -f <(python -c "
import json;[print(x['ro']) for x in json.load(open('corrections/batch_106/ro_fixes.json',encoding='utf-8'))]" | sort -u) ro_fixes.log; grep -E "prizonierii-timpului|calificativul-rentabilitatii" ro_fixes.log | wc -l

# 2026-11-26T11:32:18 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && PYTHONIOENCODING=utf-8 python -c "
import json
fx=json.load(open('corrections/batch_106/ro_fixes.json',encoding='utf-8'))
log=open('ro_fixes.log',encoding='utf-8').read()
miss=[f for f in fx if (f['ro']+'\t'+f['old']+'\t->\t'+f['new']) not in log]
print(len(fx),'missing',len(miss)); [print(m) for m in miss]"

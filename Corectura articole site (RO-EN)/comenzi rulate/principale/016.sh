# 2026-11-21T02:11:08 | Extend tag check to compare links too
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python - <<'EOF'
t=open('tagcheck.py',encoding='utf-8').read().split('\n')
for i,l in enumerate(t):
    if l.startswith('def inner'):
        t[i]='def inner(p): return [re.sub(r"\\s+", " ", re.sub(r"<a\\b[^>]*>", "<a>", x)) for x in re.findall(r"<(?:span|em|strong|b|i|a)\\b[^>]*>", p)]'
open('tagcheck.py','w',encoding='utf-8').write('\n'.join(t))
EOF
grep -n "def inner" tagcheck.py

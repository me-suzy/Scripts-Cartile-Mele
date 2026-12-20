# 2026-12-03T07:04:40 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O006

# 2026-12-03T07:04:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do python show_ro.py O006 $i; done

# 2026-12-03T07:04:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls; grep -rio "the [a-z]* major themes[^.]*" --include=a-symptomatology-of-existentiality.html "/e/Carte/BB/17 - Site Leadership" 2>/dev/null | head

# 2026-12-03T07:05:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6 7; do python show_ro.py O006 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt"; for i in 8 9 10 11 12; do python show_ro.py O006 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/c.txt"; for i in 13 14 15 16; do python show_ro.py O006 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/d.txt"; for i in 17 18 19; do python show_ro.py O006 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/e.txt"

# 2026-12-03T07:05:15 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O006 4 | head -3; ls -la "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/"

# 2026-12-03T07:05:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && D="C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O006"; mkdir -p "$D"; for i in $(seq 4 19); do python show_ro.py O006 $i > "$D/a$i.txt"; done; wc -c "$D"/*

# 2026-12-03T07:05:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls corrections/O006 2>&1; D="C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O006"; cat "$D/a4.txt" "$D/a5.txt" "$D/a6.txt" "$D/a7.txt"

# 2026-12-03T07:05:37 | 
D="C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O006"; cat "$D/a8.txt" "$D/a9.txt" "$D/a10.txt"

# 2026-12-03T07:05:42 | 
D="C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O006"; cat "$D/a11.txt" "$D/a12.txt" "$D/a13.txt"

# 2026-12-03T07:05:51 | 
D="C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O006"; cat "$D/a14.txt" "$D/a15.txt" "$D/a16.txt"

# 2026-12-03T07:05:57 | 
D="C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O006"; cat "$D/a17.txt" "$D/a18.txt" "$D/a19.txt"

# 2026-12-03T07:06:44 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O006/ro_fixes.json 2>&1 | tail -40

# 2026-12-03T07:06:51 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O006/ro_fixes.json 2>&1 | grep -v ": OK" | head; python ro_fix.py --batch corrections/O006/ro_fixes.json 2>&1 | grep -c "found 0"

# 2026-12-03T07:06:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && tail -200 ro_fixes.log | grep -n "O006\|found" | head -20; tail -3 ro_fixes.log

# 2026-12-03T12:01:59 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python - <<'EOF'
import json
fx=json.load(open('corrections/O006/ro_fixes.json',encoding='utf-8'))
log=open('ro_fixes.log',encoding='utf-8').read()
miss=[f for f in fx if f"{f['ro']}\t{f['old']}\t->" not in log]
print(len(fx),len(miss))
for m in miss: print(m)
EOF

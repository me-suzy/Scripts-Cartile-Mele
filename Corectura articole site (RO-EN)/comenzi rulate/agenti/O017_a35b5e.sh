# 2026-12-03T12:02:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O017

# 2026-12-03T12:02:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do python show_ro.py O017 $i; done

# 2026-12-03T12:02:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6; do python show_ro.py O017 $i; done

# 2026-12-03T12:03:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9; do python show_ro.py O017 $i; done

# 2026-12-03T12:03:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 10 11 12 13; do python show_ro.py O017 $i; done

# 2026-12-03T12:03:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 14 15 16; do python show_ro.py O017 $i; done

# 2026-12-03T12:03:46 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 17 18 19; do python show_ro.py O017 $i; done

# 2026-12-03T12:03:58 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O017" && ls "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O017"

# 2026-12-03T12:04:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O017/ro_fixes.json 2>&1 | grep -v -i "^ok\|applied" | head -50; echo; python ro_fix.py --help 2>&1 | head -5

# 2026-12-03T12:04:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json
d=json.load(open('corrections/O017/ro_fixes.json',encoding='utf-8'))
print(len(d))
json.dump(d[50:],open('corrections/O017/ro_fixes_rest.json','w',encoding='utf-8'),ensure_ascii=False,indent=0)
" && python ro_fix.py --batch corrections/O017/ro_fixes_rest.json 2>&1 | grep -v ": OK$"; echo done

# 2026-12-03T12:04:59 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O017 19 | grep -c "să-și asume măsurile\|o singură carte\|Anck-su-namun" ; python show_ro.py O017 16 | grep -c "urmărească din mai multe unghiuri\|ceea ce i se întâmplă"; python show_ro.py O017 9 | grep -c "Meša Selimović\|lumânările"; rm corrections/O017/ro_fixes_rest.json

# 2026-12-03T12:05:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O017 9 | grep -o "de Me.\{1,20\}\|toate lu.\{1,12\}\|să-mi da.\{1,8\}"; python show_ro.py O017 16 | grep -o "nu de ceea.\{1,20\}\|să-l ur.\{1,40\}"; python show_ro.py O017 7 | grep -o "a căr.\{1,10\}"

# 2026-12-03T12:05:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat ro_fix.py; ls corrections/O017

# 2026-12-03T12:05:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
from pair import RO; import os
for fn,s in [('imperiul-sufletului.html','a căr'),('enigma.html','Selimovi'),('eliminati-balastul-costisitor.html','Cred c')]:
  t=open(os.path.join(RO,fn),encoding='utf-8').read(); i=t.find(s); print(fn, repr(t[i:i+25]))
"; tail -3 ro_fixes.log 2>/dev/null || python -c "from pair import OUT;print(OUT)"; head -30 show_ro.py

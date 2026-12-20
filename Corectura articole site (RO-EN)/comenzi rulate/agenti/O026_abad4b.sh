# 2026-12-03T12:05:16 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O026

# 2026-12-03T12:05:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do python show_ro.py O026 $i; done

# 2026-12-03T12:05:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5; do python show_ro.py O026 $i; done

# 2026-12-03T12:05:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 6 7 8 9; do python show_ro.py O026 $i; done

# 2026-12-03T12:05:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 10 11 12 13; do python show_ro.py O026 $i; done

# 2026-12-03T12:05:59 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 14 15 16; do python show_ro.py O026 $i; done

# 2026-12-03T19:23:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 17 18; do python show_ro.py O026 $i; done

# 2026-12-03T19:23:46 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O026/ro_fixes.json 2>&1 | tail -40

# 2026-12-03T19:23:55 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O026/ro_fixes.json 2>&1 | grep -v ": OK$" | head

# 2026-12-03T19:24:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O026 0 | grep -c "propria conștiință"; python show_ro.py O026 1 | grep -o "se afirmă în mod unic\|exercitarea leadershipului\|gândirii axate"; python show_ro.py O026 2 | grep -o "surse bibliografice\|subtil</em> printre\|aceiași indivizi\|să-și dea seama"; python show_ro.py O026 3 | grep -o "pe termen scurt datorită\|să experimentezi capacitățile\|într-o virtute\|făcând un anume\|loterie unde nimic\|al cărui scop\|să te propulseze\|cele mai multe puncte\|Leadershipul este oferta\|specifice stilului"; python show_ro.py O026 4 | grep -o "Russell\|- Atunci de ce\|propriii copii\|o valoare TRUE\|acceptul lor\|Înșiși oamenii\|leadershipului său\|te trezești\|Lampa"; python show_ro.py O026 5 | grep -o "feței...</em>\|importantă aici\|le integrează"; python show_ro.py O026 6 | grep -o "opricinicilor\|Serafima"

# 2026-12-03T19:24:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && export PYTHONIOENCODING=utf-8; python show_ro.py O026 0 | grep -c "propria conștiință"; python show_ro.py O026 1 | grep -o "se afirmă în mod unic\|exercitarea leadershipului\|gândirii axate"; python show_ro.py O026 2 | grep -o "surse bibliografice\|subtil</em> printre\|aceiași indivizi\|să-și dea seama"; python show_ro.py O026 3 | grep -o "pe termen scurt datorită\|să experimentezi capacitățile\|într-o virtute\|făcând un anume\|loterie unde nimic\|al cărui scop\|să te propulseze\|cele mai multe puncte\|Leadershipul este oferta\|specifice stilului"; python show_ro.py O026 4 | grep -o "Russell\|- Atunci de ce\|propriii copii\|o valoare TRUE\|acceptul lor\|Înșiși oamenii\|leadershipului său\|te trezești\|Lampa"; python show_ro.py O026 5 | grep -o "feței...</em>\|importantă aici\|le integrează"; python show_ro.py O026 6 | grep -o "opricinicilor\|Serafima"

# 2026-12-03T19:24:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O026 0 > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/a0.txt; grep -o "propria con.tiin.." /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/a0.txt; wc -c /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/a0.txt

# 2026-12-03T19:24:27 | 
cd /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad && grep -o "propria con.\{0,12\}" a0.txt | od -c | head; cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline"; ls; ls corrections/O026

# 2026-12-03T19:24:31 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -a "scara-laterala\|leadershipul-si-arta\|copy-paste\|loterie" ro_fixes.log | tail -30; sed -n 1,60p ro_fix.py

# 2026-12-03T19:24:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
from pair import RO; import os
for f,s in [('scara-laterala.html','propria conștiință'),('leadershipul-si-arta.html','se afirmă în mod unic'),('leadershipul-ca-o-loterie.html','pe termen scurt datorită'),('leadership-providers.html','dată de specificul')]:
  print(f, open(os.path.join(RO,f),encoding='utf-8').read().count(s))
"

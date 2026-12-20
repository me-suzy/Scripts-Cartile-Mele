# 2026-12-04T00:35:28 | Fix Espinoy in RO; check EN
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -o ".\{60\}Esp\?i[a-z]*oy.\{30\}" the-content-of-leadership.html; cd ../../alte/corectura_pipeline && python ro_fix.py continutul-leadershipului.html "Prințului de Episuoy" "Prințului de Espinoy"

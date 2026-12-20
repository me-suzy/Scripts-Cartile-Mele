# 2026-12-03T12:05:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O024

# 2026-12-03T12:05:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do echo "=== $i"; python show_ro.py O024 $i; done

# 2026-12-03T12:05:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6 7 8; do echo "=== $i"; python show_ro.py O024 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt"; for i in 9 10 11 12 13 14; do echo "=== $i"; python show_ro.py O024 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/c.txt"; for i in 15 16 17 18 19; do echo "=== $i"; python show_ro.py O024 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/d.txt"

# 2026-12-03T12:05:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 15 16 17 18 19; do echo "=== $i"; python show_ro.py O024 $i; done

# 2026-12-03T12:06:33 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O024" && cat > "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O024/ro_fixes.json" <<'EOF'
[
{"ro":"in-adancul-prapastiilor-se-deschid-alte-prapastii.html","old":"cu o fața crispată","new":"cu o față crispată"},
{"ro":"in-adancul-prapastiilor-se-deschid-alte-prapastii.html","old":"doua frunți pot trece","new":"două frunți pot trece"},
{"ro":"in-adancul-prapastiilor-se-deschid-alte-prapastii.html","old":"pe care ne-o creem despre","new":"pe care ne-o creăm despre"},
{"ro":"in-adancul-prapastiilor-se-deschid-alte-prapastii.html","old":"A nu ne lasă prinși","new":"A nu ne lăsa prinși"},
{"ro":"in-adancul-prapastiilor-se-deschid-alte-prapastii.html","old":"îți directionează sufletul","new":"îți direcționează sufletul"},
{"ro":"in-adancul-prapastiilor-se-deschid-alte-prapastii.html","old":"se deschid alte prăpastii,</span>","new":"se deschid alte prăpăstii,</span>"},
{"ro":"in-numele-tatalui.html","old":"de a se depăși pe ei însuși","new":"de a se depăși pe el însuși"},
{"ro":"in-numele-tatalui.html","old":"trebuie sa predea ștafeta","new":"trebuie să predea ștafeta"},
{"ro":"in-numele-tatalui.html","old":"ori de cate ori iau","new":"ori de câte ori iau"},
{"ro":"in-numele-trandafirului.html","old":"lui David Morell,","new":"lui David Morrell,"},
{"ro":"in-numele-trandafirului.html","old":"din soiuri diferitele,","new":"din soiuri diferite,"},
{"ro":"in-numele-trandafirului.html","old":"Ceea te însoțește mereu","new":"Ceea ce te însoțește mereu"},
{"ro":"in-numele-adevarului-te-abandonez.html","old":"într-o anumită perioada a activității","new":"într-o anumită perioadă a activității"},
{"ro":"in-numele-adevarului-te-abandonez.html","old":"caracterul înșelător a lui Drew","new":"caracterul înșelător al lui Drew"},
{"ro":"in-numele-adevarului-te-abandonez.html","old":"reciprocitate și interese comun.","new":"reciprocitate și interese comune."},
{"ro":"in-aceasta-lume-gasesc-totul-pana-si-eternitatea.html","old":"pe care însăși timpul le-a făurit","new":"pe care însuși timpul le-a făurit"},
{"ro":"in-aceasta-lume-gasesc-totul-pana-si-eternitatea.html","old":"începutul unei lumi a cărui timp se acumulează într-un singur loc, dar având ramificații în orice viitor al oricărui eveniment major?","new":"începutul unei lumi al cărei timp se acumulează într-un singur loc, dar având ramificații în orice viitor al oricărui eveniment major?"},
{"ro":"in-aceasta-lume-gasesc-totul-pana-si-eternitatea.html","old":"surprinde începutul unei lumi a cărui timp","new":"surprinde începutul unei lumi al cărei timp"},
{"ro":"in-aceasta-lume-gasesc-totul-pana-si-eternitatea.html","old":"Nu am fost de-acord cu el","new":"Nu am fost de acord cu el"},
{"ro":"in-aceasta-lume-gasesc-totul-pana-si-eternitatea.html","old":"Compoziție luminoasă, a căror proprietăți","new":"Compoziție luminoasă, ale cărei proprietăți"},
{"ro":"in-aceasta-lume-gasesc-totul-pana-si-eternitatea.html","old":"ceea ce însăși Nevinson credea","new":"ceea ce însuși Nevinson credea"},
{"ro":"in-aceasta-lume-gasesc-totul-pana-si-eternitatea.html","old":"cât de greu este aplici","new":"cât de greu este să aplici"},
{"ro":"in-aceasta-lume-gasesc-totul-pana-si-eternitatea.html","old":"ce este cu imposibil de reconstituit","new":"ce este imposibil de reconstituit"},
{"ro":"include-ma-in-iertarea-ta.html","old":"dând nastere la acea de formă de curaj","new":"dând naștere la acea formă de curaj"},
{"ro":"include-ma-in-iertarea-ta.html","old":"emoțiile și sentimentele cele profunde","new":"emoțiile și sentimentele cele mai profunde"},
{"ro":"include-ma-in-iertarea-ta.html","old":"sentimentele celorlalți oamenilor","new":"sentimentele celorlalți oameni"},
{"ro":"incursiune-in-spatiul-unui-vis-numit-viitor.html","old":"nestăvilită de se vedea trăind","new":"nestăvilită de a se vedea trăind"},
{"ro":"incursiune-in-spatiul-unui-vis-numit-viitor.html","old":"calitățile inerente a lui Charles Chaplin","new":"calitățile inerente ale lui Charles Chaplin"},
{"ro":"incursiune-in-spatiul-unui-vis-numit-viitor.html","old":"ale transcenderi timpului","new":"ale transcenderii timpului"},
{"ro":"incursiune-in-spatiul-unui-vis-numit-viitor.html","old":"au înserat deseori","new":"au inserat deseori"},
{"ro":"incursiune-in-spatiul-unui-vis-numit-viitor.html","old":"esența a ceea ești","new":"esența a ceea ce ești"},
{"ro":"initiatii-au-o-cunoastere-mai-aleasa.html","old":"vedere dincolo voalul aparențelor","new":"vedere dincolo de voalul aparențelor"},
{"ro":"initiatii-au-o-cunoastere-mai-aleasa.html","old":"criză obiectivă a puterii însăși","new":"criză obiectivă a puterii înseși"},
{"ro":"initiatii-au-o-cunoastere-mai-aleasa.html","old":"Dacă exista sute de virtuți","new":"Dacă există sute de virtuți"},
{"ro":"initiere-in-leadership.html","old":"ci doar îmi dezvoltase-mi un hobby","new":"ci doar îmi dezvoltasem un hobby"},
{"ro":"initiere-in-leadership.html","old":"celei mai mari virtuți ale mele","new":"celei mai mari virtuți a mele"},
{"ro":"initiere-in-leadership.html","old":"își dezvolta propriul lui stil","new":"își dezvoltă propriul lui stil"},
{"ro":"initiere-in-leadership.html","old":"în armonie cu tine însăți","new":"în armonie cu tine însuți"},
{"ro":"initiere-in-misterele-si-intelepciunea-lui-atum-ra.html","old":"nu ce este accidental său general","new":"nu ce este accidental sau general"},
{"ro":"initiere-in-misterele-si-intelepciunea-lui-atum-ra.html","old":"ne raportăm la procesului de iluminare","new":"ne raportăm la procesul de iluminare"},
{"ro":"initiere-in-misterele-si-intelepciunea-lui-atum-ra.html","old":"* Nota: Rachet, Guy - <em>Keops si conjuratia Ibisului</em>","new":"* Notă: Rachet, Guy - <em>Keops și conjurația Ibisului</em>"},
{"ro":"initium.html","old":"arătată de tânărul el față de","new":"arătată de tânărul față de"},
{"ro":"innuendo-II.html","old":"Este ceea îmi mișcă","new":"Este ceea ce îmi mișcă"},
{"ro":"innuendo-II.html","old":"evenimentelor traite la un moment","new":"evenimentelor trăite la un moment"},
{"ro":"innuendo-II.html","old":"suprem, a cărui legi de toleranță","new":"suprem, ale cărui legi de toleranță"},
{"ro":"innuendo-II.html","old":"în confruntarea cu realitate.","new":"în confruntarea cu realitatea."},
{"ro":"innuendo.html","old":"specifice aristului","new":"specifice artistului"},
{"ro":"innuendo.html","old":"curenților de înaltă frecvență ale insistenței","new":"curenților de înaltă frecvență ai insistenței"},
{"ro":"innuendo.html","old":"libertatea de crea și experimenta","new":"libertatea de a crea și a experimenta"},
{"ro":"innuendo.html","old":"guvernată de emoții, a căror criteriu","new":"guvernată de emoții, al căror criteriu"},
{"ro":"leadership-inspirational.html","old":"ca ritm, cadența și direcția","new":"ca ritm, cadență și direcție"},
{"ro":"leadership-inspirational.html","old":"interacțiunile și rolurilor acestora","new":"interacțiunile și rolurile acestora"},
{"ro":"leadership-inspirational.html","old":"în cadrul de procesului evaluare","new":"în cadrul procesului de evaluare"},
{"ro":"leadership-inspirational.html","old":"sunet si jocul actoricesc.Toate","new":"sunet și jocul actoricesc. Toate"},
{"ro":"interactiuni-si-relatii-interumane.html","old":"le pune în valoarea calitățile","new":"le pune în valoare calitățile"},
{"ro":"interactiuni-si-relatii-interumane.html","old":"prin însăși experiențele tale","new":"prin înseși experiențele tale"},
{"ro":"interactiuni-si-relatii-interumane.html","old":"fiind inclinați să se bazeze","new":"fiind înclinați să se bazeze"},
{"ro":"interactiuni-si-relatii-interumane.html","old":"nu își schimba conturul","new":"nu își schimbă conturul"},
{"ro":"interactiuni-si-relatii-interumane.html","old":"mai mult decât dramatică?","new":"mai mult decât dramatic?"},
{"ro":"structura-intim-emotionala.html","old":"compozitor Prokofief percepe","new":"compozitor Prokofiev percepe"},
{"ro":"structura-intim-emotionala.html","old":"rămâne fără uvertura și","new":"rămâne fără uvertură și"},
{"ro":"structura-intim-emotionala.html","old":"aflat în permanență combustie","new":"aflat în permanentă combustie"},
{"ro":"structura-intim-emotionala.html","old":"În orice, caz, filmul","new":"În orice caz, filmul"},
{"ro":"structura-intim-emotionala.html","old":"Cu sigurantă, este","new":"Cu siguranță, este"},
{"ro":"ioana-sarah-II.html","old":"poate într o zi vei","new":"poate într-o zi vei"},
{"ro":"ioana-sarah-II.html","old":"sunt unele desebite despre","new":"sunt unele deosebite despre"},
{"ro":"ioana-sarah-II.html","old":"din cele peste 20 cărți","new":"din cele peste 20 de cărți"},
{"ro":"ioana-sarah-II.html","old":"pune în mișcare întreagă lume","new":"pune în mișcare întreaga lume"},
{"ro":"ioana-sarah-II.html","old":"capteaza prost imaginile","new":"captează prost imaginile"}
]
EOF
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O024/ro_fixes.json 2>&1 | tail -30

# 2026-12-03T19:23:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O024 1 | grep -c "o față crispată"; python show_ro.py O024 6 | grep -o "al cărei timp" | wc -l; python show_ro.py O024 3 | grep -c "pe el însuși"

# 2026-12-03T19:23:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O024 1 | grep -o "o f[aă][tț][aă] crispat[aă]"; python show_ro.py O024 19 | grep -o "într.o zi vei"; python show_ro.py O024 3 | grep -o "se depăși pe .. însuși"

# 2026-12-03T19:23:14 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && head -60 ro_fix.py; grep -n "argv\|argparse\|add_argument\|write" ro_fix.py

# 2026-12-03T19:23:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
from pair import RO,OUT;print(RO,OUT)"; python - <<'EOF'
from pair import RO, OUT
import os
t=open(os.path.join(RO,"ioana-sarah-II.html"),encoding="utf-8").read()
print("într o zi" in t, "într-o zi vei" in t)
EOF
grep -c "ioana-sarah-II" "$(python -c 'from pair import OUT;print(OUT)')/ro_fixes.log"; grep "O024\|ioana-sarah-II\|in-numele-tatalui" "$(python -c 'from pair import OUT;print(OUT)')/ro_fixes.log" | tail -5

# 2026-12-03T19:23:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python - <<'EOF'
import json,os
from pair import RO
fx=json.load(open("corrections/O024/ro_fixes.json",encoding="utf-8"))
print(len(fx))
for x in fx:
    t=open(os.path.join(RO,x["ro"]),encoding="utf-8").read().replace("\r\n","\n")
    if x["new"] not in t: print("MISSING",x["ro"],x["new"])
EOF

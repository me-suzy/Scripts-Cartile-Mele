# 2026-12-03T07:06:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O010

# 2026-12-03T07:06:51 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do echo "=== $i"; python show_ro.py O010 $i; done

# 2026-12-03T07:07:01 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6 7 8; do echo "=== $i"; python show_ro.py O010 $i; done

# 2026-12-03T12:02:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 9 10 11 12 13; do echo "=== $i"; python show_ro.py O010 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b2.txt"; wc -c "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b2.txt"

# 2026-12-03T12:02:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 14 15 16 17 18; do echo "=== $i"; python show_ro.py O010 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b3.txt"; for i in 19 20 21 22; do echo "=== $i"; python show_ro.py O010 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b4.txt"

# 2026-12-03T12:03:17 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O010 && cat > corrections/O010/ro_fixes.json <<'EOF'
[
{"ro":"arta-intre-experienta-si-creatie.html","old":"înfulecă cosciuge de","new":"înfulecă coșciuge de"},
{"ro":"arta-intre-experienta-si-creatie.html","old":"nașterea unul nou fel","new":"nașterea unui nou fel"},
{"ro":"arta-intre-cadre-si-efecte.html","old":"cea a ghetei corelată","new":"cea a gheții corelată"},
{"ro":"arta-intre-cadre-si-efecte.html","old":"se unesc, interacționeaza și","new":"se unesc, interacționează și"},
{"ro":"arta-intre-om-si-creatie.html","old":"în filmul sau, anulând","new":"în filmul său, anulând"},
{"ro":"arta-intre-om-si-creatie.html","old":"apel la o rezultată a experienței","new":"apel la o rezultantă a experienței"},
{"ro":"arta-intre-om-si-creatie.html","old":"Aceasta este una din efectele","new":"Acesta este unul din efectele"},
{"ro":"arta-intre-preferinta-si-tematica.html","old":"evenimentele, încă această realitate","new":"evenimentele, încât această realitate"},
{"ro":"arta-intre-preferinta-si-tematica.html","old":"limitelor commune","new":"limitelor comune"},
{"ro":"arta-intre-preferinta-si-tematica.html","old":"maturizare, reprezintănd","new":"maturizare, reprezentând"},
{"ro":"arta-intre-particular-si-general.html","old":"lumi, una dreaptă și altă stângă","new":"lumi, una dreaptă și alta stângă"},
{"ro":"arta-intre-particular-si-general.html","old":"lumi: una dreaptă și altă stângă","new":"lumi: una dreaptă și alta stângă"},
{"ro":"arta-intre-particular-si-general.html","old":"când la iepure și oaie","new":"când de la iepure și oaie"},
{"ro":"arta-intre-particular-si-general.html","old":"iluzii fără surprinzi","new":"iluzii fără să surprinzi"},
{"ro":"arta-intre-particular-si-general.html","old":"(sus, jos; stînga, dreapta)","new":"(sus, jos; stânga, dreapta)"},
{"ro":"arta-intre-particular-si-general.html","old":"imaginii vizuale al ansamblului","new":"imaginii vizuale a ansamblului"},
{"ro":"arta-intre-particular-si-general.html","old":"de a vedea dincolo ceea ce percepem","new":"de a vedea dincolo de ceea ce percepem"},
{"ro":"arta-intre-tema-si-culoare.html","old":"inevitabil imaginat alții","new":"inevitabil imaginat altfel"},
{"ro":"arta-intre-tema-si-culoare.html","old":"o adevărata capodoperă","new":"o adevărată capodoperă"},
{"ro":"arta-intre-tema-si-culoare.html","old":"Ea reprezintă este ideea","new":"Ea reprezintă ideea"},
{"ro":"arta-intre-tema-si-culoare.html","old":"prelucrate artistuc","new":"prelucrate artistic"},
{"ro":"arta-intre-tema-si-culoare.html","old":"dat fiindcă tehnica","new":"dat fiind că tehnica"},
{"ro":"arta-intre-tema-si-culoare.html","old":"dintre un tabloul principal","new":"dintre un tablou principal"},
{"ro":"arta-intre-tema-si-culoare.html","old":"Imensa sarcina a culorilor","new":"Imensa sarcină a culorilor"},
{"ro":"arta-intre-tema-si-culoare.html","old":"(viciul său virtutea)","new":"(viciul sau virtutea)"},
{"ro":"arta-intre-viziune-si-efect.html","old":"conținutul creației sale, așa încât originalitatea să se nască din acea concordanță stabilită între esență și aparență.</em>","new":"conținutul creației tale, așa încât originalitatea să se nască din acea concordanță stabilită între esență și aparență.</em>"},
{"ro":"arta-intre-viziune-si-efect.html","old":"pornind de la muzica să","new":"pornind de la muzică să"},
{"ro":"arta-intre-viziune-si-efect.html","old":"formă a cauzalități dintre certitudine","new":"formă a cauzalității dintre certitudine"},
{"ro":"arta-intre-viziune-si-efect.html","old":"formă a cauzalități dintre aleatoriu","new":"formă a cauzalității dintre aleatoriu"},
{"ro":"arta-intre-viziune-si-efect.html","old":"materialul de intrare cu cel de ieșire","new":"materialul de intrare de cel de ieșire"},
{"ro":"arta-pentru-arta.html","old":"exista cineva care să nu-i placă","new":"exista cineva căruia să nu-i placă"},
{"ro":"arta-pentru-arta.html","old":"discuțiilor libere care acel factor","new":"discuțiilor libere care este acel factor"},
{"ro":"arta-este-ecoul-sufletului-in-forma-vizibila.html","old":"eleganța întruchipată !","new":"eleganța întruchipată!"},
{"ro":"arta-este-expresia-senzatiei-gustului.html","old":"Ele pare a pune","new":"Ele par a pune"},
{"ro":"arta-este-expresia-senzatiei-gustului.html","old":"versiunea finală al unui produs","new":"versiunea finală a unui produs"},
{"ro":"arta-este-expresia-senzatiei-gustului.html","old":"cât zaharul nu","new":"cât zahărul nu"},
{"ro":"arta-este-expresia-senzatiei-gustului.html","old":"sfera estetici","new":"sfera esteticii"},
{"ro":"arta-este-expresia-senzatiei-gustului.html","old":"specificitatea sași care","new":"specificitatea sa și care"},
{"ro":"arta-este-expresia-senzatiei-gustului.html","old":"scriitorul Francois Chenet","new":"scriitorul François Chenet"},
{"ro":"arta-este-reflexia-sufletului-in-miscare.html","old":"în sinea dintr-o dată","new":"în sinea ei dintr-o dată"},
{"ro":"art-nouveau.html","old":"a purifica și adâncind","new":"a purifica și a adânci"},
{"ro":"art-nouveau.html","old":"era aceea ce a mă exprima","new":"era aceea de a mă exprima"},
{"ro":"art-nouveau.html","old":"ce vreau sa evidențiez","new":"ce vreau să evidențiez"},
{"ro":"art-nouveau.html","old":"El conțiine un fragment","new":"El conține un fragment"},
{"ro":"art-nouveau.html","old":"făcându-te, mai îndrăzneț","new":"făcându-te mai îndrăzneț"},
{"ro":"arta-cuprinsa-in-orizontul-pierdut-al-sinelui.html","old":"dezaprobatoare față toți","new":"dezaprobatoare față de toți"},
{"ro":"arta-cuprinsa-in-orizontul-pierdut-al-sinelui.html","old":"satisfacerea simțământul egoist","new":"satisfacerea simțământului egoist"},
{"ro":"arta-cuprinsa-in-orizontul-pierdut-al-sinelui.html","old":"emite judecați de valoare","new":"emite judecăți de valoare"},
{"ro":"arta-cuprinsa-in-orizontul-pierdut-al-sinelui.html","old":"de la premiza că","new":"de la premisa că"},
{"ro":"arta-cuprinsa-in-orizontul-pierdut-al-sinelui.html","old":"viziunea unei imaginii pictate","new":"viziunea unei imagini pictate"},
{"ro":"arta-cuprinsa-in-orizontul-pierdut-al-sinelui.html","old":"dar facând lumină","new":"dar făcând lumină"},
{"ro":"arta-cuprinsa-in-orizontul-pierdut-al-sinelui.html","old":"Fiindcă însăși felul lui de-și etala","new":"Fiindcă însuși felul lui de a-și etala"},
{"ro":"arta-cuprinsa-in-orizontul-pierdut-al-sinelui.html","old":"produce teama și deprimare","new":"produce teamă și deprimare"},
{"ro":"insamantari-artificiale.html","old":"plin de reprezentari ale","new":"plin de reprezentări ale"},
{"ro":"insamantari-artificiale.html","old":"seamăna cu pictura","new":"seamănă cu pictura"},
{"ro":"insamantari-artificiale.html","old":"supremă si exclusivistă","new":"supremă și exclusivistă"},
{"ro":"insamantari-artificiale.html","old":"stocate intr-un soi","new":"stocate într-un soi"},
{"ro":"insamantari-artificiale.html","old":"a unei lumii îndepărtate","new":"a unei lumi îndepărtate"},
{"ro":"expresia-artistica.html","old":"ordonează infinită mișcare","new":"ordonează infinita mișcare"},
{"ro":"sinestezia-artistica.html","old":"șoptesc cu rezonantă","new":"șoptesc cu rezonanță"},
{"ro":"sinestezia-artistica.html","old":"asupra realități, cu o plajă","new":"asupra realității, cu o plajă"},
{"ro":"sinestezia-artistica.html","old":"elementele pe care am reușit să le atribui","new":"elementele cărora am reușit să le atribui"},
{"ro":"sinestezia-artistica.html","old":"să ransform aceste","new":"să transform aceste"},
{"ro":"de-parca-as-dori-sa-nu-fiu-decat-privire.html","old":"\"falie a realului, exact","new":"\"falie a realului\", exact"},
{"ro":"de-parca-as-dori-sa-nu-fiu-decat-privire.html","old":"unei scene plină de suspans","new":"unei scene pline de suspans"},
{"ro":"de-parca-as-dori-sa-nu-fiu-decat-privire.html","old":"modul de prezentare al realității","new":"modul de prezentare a realității"},
{"ro":"cum-va-place.html","old":"întrea atâtea criterii","new":"între atâtea criterii"},
{"ro":"cum-va-place.html","old":"dar al cărui referință","new":"dar a cărui referință"},
{"ro":"cum-va-place.html","old":"pe care o cauta gândirea mea","new":"pe care o căuta gândirea mea"},
{"ro":"cum-va-place.html","old":"contactul cu ține ei","new":"contactul cu tine ei"},
{"ro":"aseisthos.html","old":"ci asculta. Ascultă cu răbdare","new":"ci asculta. Asculta cu răbdare"},
{"ro":"aseisthos.html","old":"sub forma de gravuri","new":"sub formă de gravuri"},
{"ro":"aseisthos.html","old":"pagini vii unui manuscris","new":"pagini vii a unui manuscris"},
{"ro":"la-intersectia-dintre-intentie-stare-de-spirit-si-proces.html","old":"pe Stuard Briscoe","new":"pe Stuart Briscoe"},
{"ro":"la-intersectia-dintre-intentie-stare-de-spirit-si-proces.html","old":"vroiau să facă","new":"voiau să facă"},
{"ro":"la-intersectia-dintre-intentie-stare-de-spirit-si-proces.html","old":"autenticitatea ta obtinrea","new":"autenticitatea ta obținerea"},
{"ro":"la-intersectia-dintre-intentie-stare-de-spirit-si-proces.html","old":"în „barca” ta” se","new":"în „barca” ta se"},
{"ro":"la-intersectia-dintre-intentie-stare-de-spirit-si-proces.html","old":"să nu poate fi nici","new":"să nu poată fi nici"},
{"ro":"la-intersectia-dintre-intentie-stare-de-spirit-si-proces.html","old":"încurajeze aceeiași acțiune","new":"încurajeze aceeași acțiune"},
{"ro":"leadership-autentic.html","old":"modalitatea de te împlini","new":"modalitatea de a te împlini"},
{"ro":"leadership-autentic.html","old":"descrerea","new":"descrierea"}
]
EOF
python ro_fix.py --batch corrections/O010/ro_fixes.json 2>&1 | tail -30

# 2026-12-03T12:03:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O010/ro_fixes.json 2>&1 | grep -v ": OK" | head; 

# 2026-12-03T12:03:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json,subprocess
fx=json.load(open('corrections/O010/ro_fixes.json',encoding='utf-8'))
out=''.join(subprocess.run(['python','show_ro.py','O010',str(i)],capture_output=True,text=True,encoding='utf-8').stdout for i in range(23))
bad=[f for f in fx if f['new'] not in out]
print(len(fx),'entries; missing:',bad)
"

# 2026-12-03T12:03:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import json,subprocess,os
fx=json.load(open('corrections/O010/ro_fixes.json',encoding='utf-8'))
env=dict(os.environ,PYTHONIOENCODING='utf-8')
out=''.join(subprocess.run(['python','show_ro.py','O010',str(i)],capture_output=True,text=True,encoding='utf-8',env=env).stdout for i in range(23))
bad=[f['old'] for f in fx if f['new'] not in out]
print(len(fx),'entries; missing:',bad)
"

# 2026-12-03T12:03:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O010 22 | grep -o "descr[a-z]*ea" ; python show_ro.py O010 0 | grep -o "nașterea un[a-z]* nou"; python show_ro.py O010 0 | grep -o "cosciuge\|coșciuge"

# 2026-12-03T12:03:53 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat ro_fix.py | head -80; grep -n "RO_DIR\|ro_dir\|path\|open(" show_ro.py | head -20

# 2026-12-03T12:03:57 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import json,os
from pair import RO
fx=json.load(open('corrections/O010/ro_fixes.json',encoding='utf-8'))
bad=[]
for f in fx:
    t=open(os.path.join(RO,f['ro']),'rb').read().decode('utf-8').replace('\r\n','\n')
    if f['new'] not in t or (f['old'] in t and f['old'] not in f['new']): bad.append(f['old'])
print(len(fx),'checked; problems:',bad)
"; grep -c "O010\|$(date +%Y-%m-%d)" ro_fixes.log

# 2026-12-03T12:04:01 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import os,re
from pair import RO
for fn,k in [('arta-intre-tema-si-culoare.html','un tablou'),('arta-cuprinsa-in-orizontul-pierdut-al-sinelui.html','unei imagin'),('la-intersectia-dintre-intentie-stare-de-spirit-si-proces.html','autenticitatea ta')]:
    t=open(os.path.join(RO,fn),'rb').read().decode('utf-8')
    for m in re.finditer(k,t): print(fn, repr(t[m.start()-30:m.end()+40]))
"

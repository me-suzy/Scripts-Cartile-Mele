# 2026-12-03T07:04:40 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O007

# 2026-12-03T07:04:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O007 0

# 2026-12-03T07:04:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat ro_fix.py | head -80

# 2026-12-03T07:04:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O007 1; python show_ro.py O007 2; python show_ro.py O007 3

# 2026-12-03T07:05:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6; do python show_ro.py O007 $i; done

# 2026-12-03T07:05:13 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10; do python show_ro.py O007 $i; done

# 2026-12-03T07:05:23 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 11 12 13 14; do python show_ro.py O007 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt"; echo ok

# 2026-12-03T07:05:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 15 16 17; do python show_ro.py O007 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/c.txt"; echo ok

# 2026-12-03T07:05:46 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -n "RO\b\|^RO\|RO =" pair.py | head; python -c "
from pair import RO; import os
t=open(os.path.join(RO,'adaosuri-VI.html'),encoding='utf-8').read()
for k in ['aceleași fel']:
  i=t.find(k); print(repr(t[i-20:i+200])); j=t.find(k,i+1); print(repr(t[j-150:j+20]))
"

# 2026-12-03T07:05:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
from pair import RO; import os
t=open(os.path.join(RO,'adaosuri-VI.html'),encoding='utf-8').read().replace('\r\n','\n')
k='aceleași fel'
i=t.find(k); print(repr(t[i:i+160])); j=t.find(k,i+1); print(repr(t[j-200:j+20]))
"

# 2026-12-03T07:06:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O007 && cat > corrections/O007/ro_fixes.json <<'EOF'
[
{"ro":"adaosuri-VI.html","old":"în aceleași fel în care pisica se joacă cu motoceii. Acesta este tot secretul.</p>\n\t\t<p class=\"text_obisnuit\">Liniștea","new":"în același fel în care pisica se joacă cu motoceii. Acesta este tot secretul.</p>\n\t\t<p class=\"text_obisnuit\">Liniștea"},
{"ro":"adaosuri-VI.html","old":"în aceleași fel","new":"în același fel"},
{"ro":"adaosuri-VI.html","old":"un citat din biblie","new":"un citat din Biblie"},
{"ro":"adaosuri-VI.html","old":"impreviziblitate","new":"imprevizibilitate"},
{"ro":"adaosuri-VI.html","old":"se vor schimbă atât","new":"se vor schimba atât"},
{"ro":"adaosuri-VI.html","old":"învățători, vlăstarele cele rele\"","new":"învățători, \"vlăstarele cele rele\""},
{"ro":"adaosuri-VI.html","old":"dar prea puțini nu au inițiativa","new":"dar prea puțini au inițiativa"},
{"ro":"adaosuri-VI.html","old":"comoară care sta tot","new":"comoară care stă tot"},
{"ro":"adaosuri-VI.html","old":"o carte pe săptămâna","new":"o carte pe săptămână"},
{"ro":"adaosuri-VI.html","old":"mama, copii, cumătrii","new":"mama, copiii, cumătrii"},
{"ro":"adaosuri.html","old":"leadershipului și a opțiunilor lui","new":"leadershipului și al opțiunilor lui"},
{"ro":"adaosuri.html","old":"prin intermediului modelului","new":"prin intermediul modelului"},
{"ro":"adaosuri.html","old":"puterea lor de se reface","new":"puterea lor de a se reface"},
{"ro":"adaosuri.html","old":"să-și poată optima","new":"să-și poată optimiza"},
{"ro":"adaosuri.html","old":"sub forma de reflex","new":"sub formă de reflex"},
{"ro":"adelante.html","old":"de mă legitima","new":"de a mă legitima"},
{"ro":"adelante.html","old":"<em>inteligent sound","new":"<em>intelligent sound"},
{"ro":"adelante.html","old":"unei energii egală cu","new":"unei energii egale cu"},
{"ro":"adelante.html","old":"trăiri autentice..","new":"trăiri autentice."},
{"ro":"adelante.html","old":"prin intermediului intensității","new":"prin intermediul intensității"},
{"ro":"aedaud.html","old":"î n mine","new":"în mine"},
{"ro":"aedaud.html","old":"nu iluminază lucruri","new":"nu iluminează lucruri"},
{"ro":"aedaud.html","old":"niciundecum","new":"nicidecum"},
{"ro":"aedaud.html","old":"La urmă urmei","new":"La urma urmei"},
{"ro":"aleph.html","old":"te învãluie cu strãlucirea","new":"te învăluie cu strălucirea"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"conceptia unei rupturi","new":"concepția unei rupturi"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"dafăimări","new":"defăimări"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"nu erau pregatiți","new":"nu erau pregătiți"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"Dacă l-as caracteriza","new":"Dacă l-aș caracteriza"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"de doua coordonate","new":"de două coordonate"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"ortogonale fundametale","new":"ortogonale fundamentale"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"asteptând să pătrundă","new":"așteptând să pătrundă"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"este reintoarcerea","new":"este reîntoarcerea"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"pusă în intregime","new":"pusă în întregime"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"elixirulului","new":"elixirului"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"își incordează","new":"își încordează"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"față de adevaratele","new":"față de adevăratele"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"cu ajutorul căruia lumea","new":"cu ajutorul cărora lumea"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"Robur, reusește","new":"Robur, reușește"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"alte traverstiri","new":"alte travestiri"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"să fie cat mai deschisă","new":"să fie cât mai deschisă"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"științei cele mai înalte","new":"științei celei mai înalte"},
{"ro":"singur-in-marele-necunoscut-al-leadershipului.html","old":"este însăși omul de știință, îngerului Domnului","new":"este însuși omul de știință, îngerul Domnului"},
{"ro":"singur-in-ceea-ce-intelegi-despre-tine.html","old":"în mijlocului căruia","new":"în mijlocul căruia"},
{"ro":"singur-in-ceea-ce-intelegi-despre-tine.html","old":"Superioritarea","new":"Superioritatea"},
{"ro":"singur-in-ceea-ce-intelegi-despre-tine.html","old":"uneia dintre cele lumi","new":"uneia dintre cele două lumi"},
{"ro":"alone-tonight.html","old":"caracteristicii de frecvență ale acestor","new":"caracteristicii de frecvență a acestor"},
{"ro":"alone-tonight.html","old":"Alone Tonight</a></span></p>","new":"Alone Tonight</a></p>"},
{"ro":"althamir.html","old":"cauți raspuns","new":"cauți răspuns"},
{"ro":"althamir.html","old":"printre rafturi cărți","new":"printre rafturi de cărți"},
{"ro":"althamir.html","old":"Mai mult decât atăt","new":"Mai mult decât atât"},
{"ro":"amin.html","old":"experimentând continu un","new":"experimentând continuu un"},
{"ro":"amin.html","old":"în inima personaj de basm","new":"în inima unui personaj de basm"},
{"ro":"ameno.html","old":"ce sălășuiește","new":"ce sălășluiește"},
{"ro":"ameno.html","old":"să hrănească spiritului nemuririi","new":"să hrănească spiritul nemuririi"},
{"ro":"ameno.html","old":"taină ce ii poate","new":"taină ce îi poate"},
{"ro":"ameno.html","old":"urmatoarele tușe","new":"următoarele tușe"},
{"ro":"amsterdam.html","old":"acțiuni posesorie","new":"acțiuni posesorii"},
{"ro":"amsterdam.html","old":"de a cotinua","new":"de a continua"},
{"ro":"amsterdam.html","old":"căutător de al sensului","new":"căutător al sensului"},
{"ro":"un-exemplu-uimitor-de-leadership.html","old":"poză în culorii vii","new":"poză în culori vii"},
{"ro":"un-exemplu-uimitor-de-leadership.html","old":"întreabă pastorul</p>","new":"întrebă pastorul.</p>"},
{"ro":"un-exemplu-uimitor-de-leadership.html","old":"care să le înviorezi spiritul","new":"care să le învioreze spiritul"},
{"ro":"un-exemplu-uimitor-de-leadership.html","old":"caracterului deosebit a celorlalți","new":"caracterului deosebit al celorlalți"},
{"ro":"o-antologie-a-literaturii-fara-frontiere.html","old":"ca și cum întreagă lume","new":"ca și cum întreaga lume"},
{"ro":"o-antologie-a-literaturii-fara-frontiere.html","old":"plin de taine a unui Don Quijote","new":"plin de taine al unui Don Quijote"},
{"ro":"un-aspect-care-nu-trebuie-neglijat.html","old":"nu s-a întors doamnă","new":"nu s-a întors doamna"},
{"ro":"un-aspect-care-nu-trebuie-neglijat.html","old":"urcat pe mașina ci,","new":"urcat pe mașină, ci,"},
{"ro":"un-aspect-care-nu-trebuie-neglijat.html","old":"neterminate, acolo se dorește un efect echivalent al deciziei ce trebuie respectată întocmai?","new":"neterminate, acolo unde se dorește un efect echivalent al deciziei ce trebuie respectată întocmai?"},
{"ro":"un-aspect-care-nu-trebuie-neglijat.html","old":"neterminate, acolo se dorește un efect echivalent al deciziei ce trebuie respectată întocmai:","new":"neterminate, acolo unde se dorește un efect echivalent al deciziei ce trebuie respectată întocmai:"},
{"ro":"un-aspect-care-nu-trebuie-neglijat.html","old":"o intruire eficientă","new":"o instruire eficientă"},
{"ro":"un-aspect-care-nu-trebuie-neglijat.html","old":"anjatatii de rând","new":"angajații de rând"},
{"ro":"o-enigma-care-se-rezolva-numai-in-mister.html","old":"cuvântului al cărei imagine lipsea","new":"cuvântului a cărui imagine lipsea"},
{"ro":"o-enigma-care-se-rezolva-numai-in-mister.html","old":"se revărsă prin","new":"se revarsă prin"}
]
EOF
PYTHONIOENCODING=utf-8 python ro_fix.py --batch corrections/O007/ro_fixes.json

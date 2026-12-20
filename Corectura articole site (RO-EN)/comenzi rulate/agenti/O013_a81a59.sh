# 2026-12-03T12:02:15 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O013

# 2026-12-03T12:02:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do echo "=== $i"; python show_ro.py O013 $i; done

# 2026-12-03T12:02:28 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6; do echo "=== $i"; python show_ro.py O013 $i; done

# 2026-12-03T12:02:46 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10 11; do echo "=== $i"; python show_ro.py O013 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b2.txt; wc -c /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b2.txt

# 2026-12-03T12:03:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls; f=$(find "/e/Carte/BB/17 - Site Leadership" -name "confession-of-a-dying-man.html" 2>/dev/null | head -3); echo "$f"; for x in $f; do :; done

# 2026-12-03T12:03:15 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -o "Sosthieen[^<]*<[^.]*\.[^.]*\.[^.]*\." confession-of-a-dying-man.html | head; grep -o "[^.]*Columbo[^.]*abat[^.]*" ../../Principal/en/columbo*.html | head -2

# 2026-12-03T12:03:17 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -o "Sosthieen.\{0,400\}" confession-of-a-dying-man.html | head

# 2026-12-03T12:03:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 12 13 14 15 16; do echo "=== $i"; python show_ro.py O013 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b3.txt

# 2026-12-03T12:03:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 17 18 19 20; do echo "=== $i"; python show_ro.py O013 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b4.txt

# 2026-12-03T12:04:25 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O013 && cat > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/mk.py <<'EOF'
import json,sys
F=[
("cercul-inimilor-surde.html","Impresionant, cred...Dar","Impresionant, cred... Dar"),
("cercul-inimilor-surde.html","(1998)</em> ”?","(1998)</em>”?"),
("cercul-inimilor-surde.html","obiectivele !","obiectivele!"),
("cercul-inimilor-surde.html","prin destănuirea","prin destăinuirea"),
("claudius-petit-coautor-al-faptei-artistice.html","\"Îl faut achever","\"Il faut achever"),
("claudius-petit-coautor-al-faptei-artistice.html","nu se mulțumește și controleze","nu se mulțumește să controleze"),
("claudius-petit-coautor-al-faptei-artistice.html","Leon-Paul Fargue","Léon-Paul Fargue"),
("claudius-petit-coautor-al-faptei-artistice.html","Puțin sunt însă","Puțini sunt însă"),
("claudius-petit-coautor-al-faptei-artistice.html","de superficială constrângere","de superficiala constrângere"),
("claudius-petit-coautor-al-faptei-artistice.html","Poate de acea arhitectura","Poate de aceea arhitectura"),
("claudius-petit-coautor-al-faptei-artistice.html","l'eglise Saint-Pierre","l'église Saint-Pierre"),
("claudius-petit-coautor-al-faptei-artistice.html","Secolul 20,Numarul 234","Secolul 20, Numărul 234"),
("vederea-clara-asculta-numai-de-ochii-care-stiu-sa-vada.html","ce mai !","ce mai!"),
("vederea-clara-asculta-numai-de-ochii-care-stiu-sa-vada.html","acel lucrul capabil","acel lucru capabil"),
("vederea-clara-asculta-numai-de-ochii-care-stiu-sa-vada.html","în care așteptare devenea","în care așteptarea devenea"),
("columbo-intruchiparea-omului-integru-moral-si-vizionar-in-idei.html","nu face niciodată abat de la","nu face niciodată abatere de la"),
("columbo-intruchiparea-omului-integru-moral-si-vizionar-in-idei.html","să nu te piezi niciodată","să nu te pierzi niciodată"),
("come-undone-II.html","pe care nici o altă unealtă","pe care nicio altă unealtă"),
("come-undone-II.html","Malcom Gladwell","Malcolm Gladwell"),
("come-undone.html","waiting for you ! \"","waiting for you!\""),
("come-undone.html","Mă găndesc","Mă gândesc"),
("come-undone.html","un atribuit al confuziei","un atribut al confuziei"),
("come-undone.html","creează incertitudinii","creează incertitudini"),
("come-undone.html","trebuie mentionat faptul că nu sunt departe de o poveste plina de fictiune","trebuie menționat faptul că nu sunt departe de o poveste plină de ficțiune"),
("come-undone.html","se avântâ prea","se avântă prea"),
("come-undone.html","care te împiedica să vezi","care te împiedică să vezi"),
("come-undone.html","de așteptare a cărei vastitate","de așteptare a cărui vastitate"),
("come-undone.html","pline de teama pentru","pline de teamă pentru"),
("come-vorrei.html","a artei aleasă cu grijă","a artei alese cu grijă"),
("come-vorrei.html","roșu intens care transcede","roșu intens care transcende"),
("come-vorrei.html","amintirii așa zis nemuritoare","amintirii așa-zis nemuritoare"),
("come-vorrei.html","să nu aparții nici unei sfere","să nu aparții niciunei sfere"),
("come-vorrei.html","aduce în prim plan","aduce în prim-plan"),
("puterea-desavarsita-a-influentei.html","mai limpede decât al lui Susan","mai limpede decât a lui Susan"),
("puterea-desavarsita-a-influentei.html","Susan vroia","Susan voia"),
("puterea-desavarsita-a-influentei.html","ușor exagerate\" ?","ușor exagerate\"?"),
("puterea-desavarsita-a-influentei.html","o temeinica înțelegere","o temeinică înțelegere"),
("puterea-desavarsita-a-influentei.html","un ehilibru","un echilibru"),
("puterea-desavarsita-a-influentei.html","să se sprjine","să se sprijine"),
("puterea-desavarsita-a-influentei.html","anumite nevoie sau dorințe","anumite nevoi sau dorințe"),
("puterea-desavarsita-a-influentei.html","din care nu mai poată ieși","din care să nu mai poată ieși"),
("puterea-desavarsita-a-influentei.html","inima iniante de","inima înainte de"),
("puterea-desavarsita-a-influentei.html","deciziile tale le va aduce","deciziile tale le vor aduce"),
("concentrarea-privirii-intr-un-vis-de-inspiratie-divina.html","pânze de suflet înstinsă","pânze de suflet întinsă"),
("concentrarea-privirii-intr-un-vis-de-inspiratie-divina.html","expresivitatea înstinsului","expresivitatea întinsului"),
("concentrarea-privirii-intr-un-vis-de-inspiratie-divina.html","stiloul, amandouă","stiloul, amândouă"),
("concentrarea-privirii-intr-un-vis-de-inspiratie-divina.html","Leonardo DaVinci, îndeplinid","Leonardo da Vinci, îndeplinind"),
("concentrarea-privirii-intr-un-vis-de-inspiratie-divina.html","este însăși doctorul Carriego","este însuși doctorul Carriego"),
("marturisirea-unui-om-pe-moarte.html","mod folositor !","mod folositor!"),
("marturisirea-unui-om-pe-moarte.html","mi-au mai rămas !","mi-au mai rămas!"),
("marturisirea-unui-om-pe-moarte.html","salva și căsători !","salva și căsători!"),
("marturisirea-unui-om-pe-moarte.html","lumea nu- ți este","lumea nu-ți este"),
("marturisirea-unui-om-pe-moarte.html","cu ideea ca doar geniul","cu ideea că doar geniul"),
("marturisirea-unui-om-pe-moarte.html","sau ca măsurile care le-ai luat au fi fost","sau că măsurile pe care le-ai luat ar fi fost"),
("marturisirea-unui-om-pe-moarte.html","încercare de a- și remedia","încercare de a-și remedia"),
("marturisirea-unui-om-pe-moarte.html","spre fortăreață spirituală numit","spre fortăreața spirituală numită"),
("marturisirea-unui-om-pe-moarte.html","orice om își să se absolve","orice om își dorește să se absolve"),
("marturisirea-unui-om-pe-moarte.html","reconsidere viața să și să ia","reconsidere viața sa și să ia"),
("marturisirea-unui-om-pe-moarte.html","De a- ți remedia","De a-ți remedia"),
("marturisirea-unui-om-pe-moarte.html","duce la o următoarea concluzie","duce la următoarea concluzie"),
("marturisirea-unui-om-pe-moarte.html","care nu- și poate","care nu-și poate"),
("marturisirea-unui-om-pe-moarte.html","viața este nu este neapărat","viața nu este neapărat"),
("marturisirea-unui-om-pe-moarte.html","Alexandre, Dumas","Alexandre Dumas"),
("confesiunile-unui-dependent-de-arta.html","compozițiilor de mari sensibilitate","compozițiilor de mare sensibilitate"),
("confesiunile-unui-dependent-de-arta.html","realități puțin denaturată","realități puțin denaturate"),
("confesiunile-unui-dependent-de-arta.html","mărturisirilor, a imaginilor","mărturisirilor, al imaginilor"),
("confesiunile-unui-dependent-de-arta.html","pot provocat reacții","pot provoca reacții"),
("confesiunile-unui-alchimist-incurabil.html","o dată cu încercarea","odată cu încercarea"),
("confesiunile-unui-alchimist-incurabil.html","a aceleași perspective","a aceleiași perspective"),
("confesiunile-unui-alchimist-incurabil.html","care este singură realitate","care este singura realitate"),
("confesiunile-unui-alchimist-incurabil.html","păstreze secretul !","păstreze secretul!"),
("confesiunile-unui-alchimist-incurabil.html","de așa zisa știință","de așa-zisa știință"),
("confesiunile-unui-alchimist-incurabil.html","alchimiei, sta în","alchimiei, stă în"),
("confesiunile-unui-alchimist-incurabil.html","omniprezente !","omniprezente!"),
("increderea-intr-un-capat-uitat-de-lume.html","imagini antonomice","imagini antinomice"),
("increderea-intr-un-capat-uitat-de-lume.html","nu o revendica nimeni","nu o revendică nimeni"),
("increderea-intr-un-capat-uitat-de-lume.html","spre descoperea unei","spre descoperirea unei"),
("confruntarea-titanilor.html","ale cărui urmări nu le poate prevedea","ale căror urmări nu le poate prevedea"),
("confruntarea-titanilor.html","voința a mă desprinde","voința de a mă desprinde"),
("confruntarea-titanilor.html","fără a satisface nici una din ele","fără a satisface niciuna din ele"),
("confruntarea-titanilor.html","spre etapă deplină","spre etapa deplină"),
("confruntarea-titanilor.html","fel de persoana ai de a face","fel de persoană ai de-a face"),
("confruntarea-titanilor.html","Nu există rețeta mai bună","Nu există rețetă mai bună"),
("confruntarea-titanilor.html","capriciile și modele unei","capriciile și modelele unei"),
("consideratii-despre-dimensiunea-cheie-a-leadershipului.html","pentru bunul simț","pentru bunul-simț"),
("consideratii-despre-dimensiunea-cheie-a-leadershipului.html","mai spun odată","mai spun o dată"),
("consideratii-despre-dimensiunea-cheie-a-leadershipului.html","unei vieți lipsită de provocări","unei vieți lipsite de provocări"),
("consideratii-despre-dimensiunea-cheie-a-leadershipului.html","ca niște obiectele de larg","ca niște obiecte de larg"),
("consideratii-despre-dimensiunea-cheie-a-leadershipului.html","al virtuților cele mai înalte","al virtuților celor mai înalte"),
("constellation-of-tatyana.html","\"Glow în the dark\"","\"Glow in the dark\""),
("constellation-of-tatyana.html","spațial-artistict","spațial-artistic"),
("constellation-of-tatyana.html","era lăsat doar în seama","era lăsată doar în seama"),
("constellation-of-tatyana.html","îmi era la îndemâna subiectul","îmi era la îndemână subiectul"),
("sensibilitatea-contemporana-reinterpretata-in-viziunea-moderna.html","celor două tabere...Îl","celor două tabere... Îl"),
("sensibilitatea-contemporana-reinterpretata-in-viziunea-moderna.html","Prokofiev îl asculta cu","Prokofiev îl ascultă cu"),
("sensibilitatea-contemporana-reinterpretata-in-viziunea-moderna.html","muzica vă trebui scrisă","muzica va trebui scrisă"),
("sensibilitatea-contemporana-reinterpretata-in-viziunea-moderna.html","Editura Tineretului, 1966.</span>","Editura Tineretului, 1966."),
("continuarea-ultimei-papusi.html","devine o manifestate a virtuții","devine o manifestare a virtuții"),
("continuarea-ultimei-papusi.html","Unui care domnește","Unul care domnește"),
("continuarea-ultimei-papusi.html","în intregime","în întregime"),
("continuarea-ultimei-papusi.html","și de despuindu-l","și despuindu-l"),
("continuarea-ultimei-papusi.html","alte ceriterii","alte criterii"),
("cosa-sei.html","multitudinea fațelor","multitudinea fețelor"),
("cosa-sei.html","te mai uiți odată","te mai uiți o dată"),
("cosa-sei.html","qualcosa di più !","qualcosa di più!"),
("cosa-sei.html","tablou al cărei poveste","tablou a cărui poveste"),
("cosa-sei.html","Starmi vicino !","Starmi vicino!"),
("cosa-sei.html","nel perderti !","nel perderti!"),
("cosa-sei.html","attiri la tua attentione","attiri la tua attenzione"),
("cosa-sei.html","ar fi trăit ei însăși","ar fi trăit ei înșiși"),
("cosa-sei.html","enigmele lumii ! ”","enigmele lumii!”"),
("cosa-sei.html","revelatoare Așadar","revelatoare. Așadar"),
("cosa-sei.html","revelație a existenței trăită","revelație a existenței trăite"),
]
json.dump([{"ro":a,"old":b,"new":c} for a,b,c in F],open(sys.argv[1],"w",encoding="utf-8"),ensure_ascii=False,indent=1)
print(len(F))
EOF
python /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/mk.py corrections/O013/ro_fixes.json && python ro_fix.py --batch corrections/O013/ro_fixes.json 2>&1 | grep -v -i "^ok\|applied" | head -40; python ro_fix.py --help 2>&1 | head -3

# 2026-12-03T12:04:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && tail -120 ro_fixes.log | grep -v ": OK" | tail -20; sed -n 1,40p ro_fix.py

# 2026-12-03T12:04:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python - <<'EOF'
import json,re,os,sys
sys.stdout.reconfigure(encoding="utf-8")
from pair import RO
for x in json.load(open("corrections/O013/ro_fixes.json",encoding="utf-8")):
    t=open(os.path.join(RO,x["ro"]),encoding="utf-8").read()
    s=re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->",t,re.S).group(1).replace("\r\n","\n")
    if s.count(x["old"])!=0 or x["new"] not in s: print("NOT APPLIED:",x["ro"],x["old"],s.count(x["old"]),s.count(x["new"]))
EOF

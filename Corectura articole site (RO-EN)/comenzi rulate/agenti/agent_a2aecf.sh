# 2026-11-25T20:13:14 | Inspect correction tool folder
cd "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr"; ls; head -c 600 pairs.json; cat ro_fix.py | head -60

# 2026-11-25T20:13:21 | Show contexts for items 1-7
cd "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr"; cat > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/b5575cfe-07cd-428a-8a20-49b3b035d093/scratchpad/g.py <<'EOF'
import json,sys,re,os
sys.stdout.reconfigure(encoding="utf-8")
P=json.load(open(r"C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr/pairs.json",encoding="utf-8"))
m={p["en"]:p["ro"] for p in P}
en=sys.argv[1]; pats=sys.argv[2:]
ro=m.get(en); print("RO:",ro)
t=open(os.path.join(r"E:\Carte\BB\17 - Site Leadership\Principal\ro",ro),encoding="utf-8").read()
s=re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->",t,re.S).group(1)
for pat in pats:
  for mm in re.finditer(pat,s):
    print("  [%s] ...%s..."%(pat,s[max(0,mm.start()-200):mm.end()+200].replace("\n"," ")))
EOF
G=/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/b5575cfe-07cd-428a-8a20-49b3b035d093/scratchpad/g.py
python $G earthquake-in-the-top-of-performances.html "Traff"
python $G google-and-leadership.html "Emyl|Const.ntinescu"
python $G harmonious-dance-of-influence.html "fasf|[a-z]{12,}"
python $G how-do-you-name-what-you-re-feeling-right-now.html "Editura|Literat"
python $G incursion-in-the-space-of-a-dream-called-the-future.html "numai puțin"
python $G the-convulsions-of-a-world-in-a-state-of-eternal-change.html "Garnier"
python $G a-first-link-in-a-chain.html "Spectacolul"

# 2026-11-25T20:13:30 | Show contexts for items 3,6-12
G=/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/b5575cfe-07cd-428a-8a20-49b3b035d093/scratchpad/g.py
python $G harmonious-dance-of-influence.html "\S*fas\S*|emoțiile\.af"  | grep -o '\[.*' | cut -c1-20 ; cd "/e/Carte/BB/17 - Site Leadership/Principal/ro"; grep -o '.\{30\}fas[^ ]*.\{30\}' dansul-armonios-al-influentei.html; grep -o '.\{30\}emoțiile\.af.\{10\}' dansul-armonios-al-influentei.html
python $G the-convulsions-of-a-world-in-a-state-of-eternal-change.html "G.r?n.er|Jean"
python $G a-matrix-of-the-poetic-world.html "sciitor"
python $G a-never-ending-friendship.html "Alegător"
python $G a-lost-lamb-in-the-depths-of-darkness.html "te păși"
python $G character-favors-success.html "campani"
python $G essentiality-in-leadership.html "Boca"

# 2026-11-25T20:13:36 | Context for items 3b,6,13,14,16
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro"; grep -c 'Garnier' convulsiile-unei-lumi-in-vesnica-schimbare.html; grep -o '.\{20\}emoțiile\.af.\{5\}' dansul-armonios-al-influentei.html | od -c | head; 
G=/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/b5575cfe-07cd-428a-8a20-49b3b035d093/scratchpad/g.py
python $G aphorisms-and-well-polished-opinions-II.html "rector|decan|lector"
python $G creating-an-authentic-universe-by-recruiting-characters-from-reality.html "găsirea|Lenin"
python $G the-beautiful-unknown-woman-hides-her-secrets-under-seven-waves.html "v.luri"

# 2026-11-25T20:13:45 | Check junk and additions-IV headings
G=/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/b5575cfe-07cd-428a-8a20-49b3b035d093/scratchpad/g.py
python $G harmonious-dance-of-influence.html "emoțiile\.af" | cut -c1-80
python - <<'EOF'
import re,sys
sys.stdout.reconfigure(encoding="utf-8")
t=open(r"E:\Carte\BB\17 - Site Leadership\Principal\ro\dansul-armonios-al-influentei.html",encoding="utf-8").read()
for m in re.finditer(r"emoțiile\.af",t): print(repr(t[m.start()-30:m.end()+10]))
EOF
python $G additions-IV.html "<p class=\"text_obisnuit2\">[^<]{0,200}</p>" | head -40

# 2026-11-25T20:13:52 | Check EN version for item 3 context
cd "/e/Carte/BB/17 - Site Leadership/Principal/en"; grep -o '.\{60\}truly.\{80\}\|.\{80\}really was.\{60\}\|.\{60\}essence of who.\{100\}\|.\{60\}essence of what.\{100\}' harmonious-dance-of-influence.html; grep -o '.\{80\}what makes him unique.\{20\}\|.\{60\}unique:.\{40\}\|.\{60\}reproduce the essence.\{60\}' harmonious-dance-of-influence.html

# 2026-11-25T20:14:02 | Apply batch of RO fixes
cd "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr"; B=/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/b5575cfe-07cd-428a-8a20-49b3b035d093/scratchpad/b1.json
cat > $B <<'EOF'
[
{"ro":"cutremur-in-topul-performantelor.html","old":"Old Traffrod","new":"Old Trafford"},
{"ro":"google-si-leadershipul.html","old":"Emyl Constentinescu","new":"Emil Constantinescu"},
{"ro":"dansul-armonios-al-influentei.html","old":"era elafasfasfas cu","new":"era el cu"},
{"ro":"dansul-armonios-al-influentei.html","old":"emoțiile.af</p>","new":"emoțiile.</p>"},
{"ro":"dansul-armonios-al-influentei.html","old":"îl fasfasace unic","new":"îl face unic"},
{"ro":"dansul-armonios-al-influentei.html","old":"răspunsfasul","new":"răspunsul"},
{"ro":"dansul-armonios-al-influentei.html","old":"esența:fasfasfasfas suntem","new":"esența: suntem"},
{"ro":"ce-nume-dai-la-ceea-ce-simti-acum.html","old":"Editura Literatură de stat pentru literatură și artă","new":"Editura de Stat pentru Literatură și Artă"},
{"ro":"incursiune-in-spatiul-unui-vis-numit-viitor.html","old":"spațiului, numai puțin adevărate","new":"spațiului, nu mai puțin adevărate"},
{"ro":"o-prima-veriga-dintr-un-lant.html","old":"Spectacolul suporta două șocuri","new":"Spectatorul suporta două șocuri"},
{"ro":"un-matrix-al-lumii-poetice.html","old":"unui sciitor","new":"unui scriitor"},
{"ro":"o-prietenie-care-nu-se-termina-niciodata.html","old":"Alegătorul de cursă","new":"Alergătorul de cursă"},
{"ro":"o-prietenie-care-nu-se-termina-niciodata.html","old":"Alegătorul gândește","new":"Alergătorul gândește"},
{"ro":"un-miel-ratacit-in-adancul-intunericului.html","old":"de a te păși pe tine","new":"de a te depăși pe tine"},
{"ro":"caracterul-favorizeaza-succesul.html","old":"propriei sale campanii","new":"propriei sale companii"},
{"ro":"esentialitatea-in-leadership.html","old":"aria lui Boca -","new":"aria lui Broca -"},
{"ro":"esentialitatea-in-leadership.html","old":"Aria lui Boca este","new":"Aria lui Broca este"},
{"ro":"aforisme-si-pareri-bine-slefuite-II.html","old":"rector, decât sau lector","new":"rector, decan sau lector"},
{"ro":"aforisme-si-pareri-bine-slefuite-II.html","old":"o mie de de ani","new":"o mie de ani"},
{"ro":"crearea-unui-univers-autentic-prin-recrutarea-personajelor-din-realitate.html","old":"era găsirea bineînțeles în film","new":"era găsirea lui Lenin bineînțeles în film"}
]
EOF
python ro_fix.py --batch $B

# 2026-11-25T20:14:08 | Scan all RO SASA bodies for doubled words
python - <<'EOF'
import json,re,os,sys
sys.stdout.reconfigure(encoding="utf-8")
P=json.load(open(r"C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr/pairs.json",encoding="utf-8"))
for p in P:
  fp=os.path.join(r"E:\Carte\BB\17 - Site Leadership\Principal\ro",p["ro"])
  if not os.path.exists(fp): continue
  t=open(fp,encoding="utf-8").read()
  m=re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->",t,re.S)
  if not m: continue
  s=re.sub(r"<[^>]+>"," <> ",m.group(1))
  for mm in re.finditer(r"(?<![\w-])(\w+)\s+\1(?![\w-])",s,re.I|re.U):
    w=mm.group(1)
    if w.isdigit(): continue
    print(p["ro"],"|",repr(s[max(0,mm.start()-50):mm.end()+40]))
EOF

# 2026-11-25T20:14:47 | Apply doubled-word fixes
cd "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr"; B=/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/b5575cfe-07cd-428a-8a20-49b3b035d093/scratchpad/b2.json
cat > $B <<'EOF'
[
{"ro":"nu-pot-spune-o-minciuna.html","old":"ai dorit se se deruleze","new":"ai dorit să se deruleze"},
{"ro":"o-pasare-al-carei-puf-se-pierde-in-zare.html","old":"Un om care care NU-l","new":"Un om care NU-l"},
{"ro":"un-graunte-de-nisip-in-nesfarsitul-desert-al-lumilor.html","old":"triumfă un un singur","new":"triumfă un singur"},
{"ro":"a-kind-of-magic.html","old":"măsoară prin prin felul","new":"măsoară prin felul"},
{"ro":"un-fior-de-gheata-in-amintirea-calatorului-pierdut.html","old":"atunci când când tot","new":"atunci când tot"},
{"ro":"un-pas-important-in-domeniul-stiintei.html","old":"căreia nimic nimic nu","new":"căreia nimic nu"},
{"ro":"antichristul.html","old":"Ei sunt sunt creatorii","new":"Ei sunt creatorii"},
{"ro":"arta-este-expresia-senzatiei-gustului.html","old":"lucrul care care îmi","new":"lucrul care îmi"},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei-II.html","old":"elementul primar primar","new":"elementul primar"},
{"ro":"carlys-song.html","old":"este de a a câștiga","new":"este de a câștiga"},
{"ro":"cosa-sei.html","old":"ca și și când","new":"ca și când"},
{"ro":"de-stellis-infinnio.html","old":"obișnuinței unei unei vederi","new":"obișnuinței unei vederi"},
{"ro":"chiar-daca-vezi-priveste-bine-ce-vezi.html","old":"nu sunt sunt doar","new":"nu sunt doar"},
{"ro":"perspective-evolutive-in-evaluarea-personalitatii-umane.html","old":"mai bună bună stimă","new":"mai bună stimă"},
{"ro":"incursiune-in-adancurile-cunoasterii-de-sine.html","old":"ca în în decorul","new":"ca în decorul"},
{"ro":"el-s-a-nascut-prea-devreme-pentru-contemporanii-sai.html","old":"seama de de diferența","new":"seama de diferența"},
{"ro":"cum-sa-livrezi-leadershipul.html","old":"și nu nu va părăsi","new":"și nu ne va părăsi"},
{"ro":"a-fi-un-lider-adevarat.html","old":"de a fi mai mai aproape","new":"de a fi mai aproape"},
{"ro":"in-adancul-prapastiilor-se-deschid-alte-prapastii.html","old":"contexte care care suntem","new":"contexte în care suntem"},
{"ro":"in-numele-adevarului-te-abandonez.html","old":"care orice orice om","new":"care orice om"},
{"ro":"ioana-sarah-II.html","old":"surprinde acea acea nemărginire","new":"surprinde acea nemărginire"},
{"ro":"mene-mene-tekel-upharsin.html","old":"ceea ce ce ascunzi","new":"ceea ce ascunzi"},
{"ro":"dezvoltare-personala-combustibilul-unui-creator-care-infraneaza-haosul.html","old":"Eu sunt sunt singurul","new":"Eu sunt singurul"},
{"ro":"realitatea-si-dublura-ei-imaginara.html","old":"Știința este este dublul","new":"Știința este dublul"},
{"ro":"renuntare-dincolo-de-creatie.html","old":"aducă aducă aminte","new":"aducă aminte"},
{"ro":"autoformarea-in-leadership-de-la-creatie-la-practica.html","old":"clocotitoare a a propriei","new":"clocotitoare a propriei"},
{"ro":"senianymo.html","old":"între ceea ceea ce","new":"între ceea ce"},
{"ro":"vederea-vorbeste-doar-pe-limba-ochilor.html","old":"ta nu nu ia","new":"ta nu ia"},
{"ro":"pacatul-va-fi-odihna-ratiunii.html","old":"meritul de a a te","new":"meritul de a te"},
{"ro":"stelele-comunica-numai-cu-stelele.html","old":"s-ar putea putea să","new":"s-ar putea să"},
{"ro":"priveste-aceasta-imagine-si-include-te-in-ea.html","old":"o mare mare importanță","new":"o mare importanță"},
{"ro":"gusta-ma-prin-impresia-vizuala.html","old":"o stare de de bine","new":"o stare de bine"},
{"ro":"estetica-unei-viziuni-izvorata-din-perceptia-gustului.html","old":"și de de o anumită","new":"și de o anumită"},
{"ro":"secunda-neagra-din-timpul-trecator.html","old":"asupra asupra relației","new":"asupra relației"},
{"ro":"cartea-cartilor.html","old":"trăiesc pentru pentru intensitatea","new":"trăiesc pentru intensitatea"},
{"ro":"crima-ascunsa-in-sfera-eligibilului.html","old":"încercarea de a a da","new":"încercarea de a da"},
{"ro":"caracterul-adanc-innoitor-al-leadershipului.html","old":"care o o experimentează","new":"care o experimentează"},
{"ro":"partea-intai-a-leadershipului.html","old":"luăm alt alt exemplu","new":"luăm alt exemplu"},
{"ro":"marile-intrebari-ale-leadershipului.html","old":"din loc orice orice înțelegere","new":"din loc orice înțelegere"},
{"ro":"ora-ultimului-pacat.html","old":"Făcând făcând apel","new":"Făcând apel"},
{"ro":"leadershipul-lui-mos-craciun.html","old":"something more more than","new":"something more than"},
{"ro":"metafizica-unei-priviri-pline-de-tentatie.html","old":"poate fi fi formulată","new":"poate fi formulată"},
{"ro":"unealta-numarul-unu-a-leadershipului.html","old":"cu ceea ce ce petrece","new":"cu ceea ce se petrece"},
{"ro":"popularizarea-leadershipului.html","old":"Cortés a a cucerit","new":"Cortés a cucerit"},
{"ro":"realitatea-din-lumea-subterana-a-omului.html","old":"comparație între între ceea","new":"comparație între ceea"},
{"ro":"reductia-eului-la-nivelul-privirii-pe-care-o-avem-asupra-realului.html","old":"cu un un alt simț","new":"cu un alt simț"},
{"ro":"reductia-eului-la-nivelul-privirii-pe-care-o-avem-asupra-realului.html","old":"fiind o o altă treaptă","new":"fiind o altă treaptă"},
{"ro":"tortura-necontenita-a-necunoscutului.html","old":"fidelitatea fidelitatea față","new":"fidelitatea față"},
{"ro":"adevarata-fericire-a-unei-fiinte-virtuoase.html","old":"ca un un puzzle","new":"ca un puzzle"},
{"ro":"viziunea-iti-inalta-asteptarile.html","old":"multor multor oameni","new":"multor oameni"},
{"ro":"priveste-incotro-mergi-caci-vei-ajunge-incotro-privesti.html","old":"ce sunt sunt ale","new":"ce sunt ale"},
{"ro":"ce-este-sau-cine-este-dumnezeu.html","old":"la care care să se roage","new":"la care să se roage"}
]
EOF
python ro_fix.py --batch $B | grep -v ': OK$'; echo done

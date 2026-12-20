# 2026-12-04T00:22:53 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls && wc -l INSTRUCTIONS_RO.md ambigue.md && grep -n "Strange words" INSTRUCTIONS_RO.md

# 2026-12-04T00:22:55 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat INSTRUCTIONS_RO.md ambigue.md && ls corrections && head -50 ro_fix.py

# 2026-12-04T00:22:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat pair.py | head -60; ls corrections/AMBIG 2>&1; ls "/e/Carte/BB/17 - Site Leadership/" 

# 2026-12-04T00:23:08 | 
mkdir -p "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad" && cat > "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py" <<'EOF'
import sys, os, re, html
sys.path.insert(0, r"E:\Carte\BB\17 - Site Leadership\alte\corectura_pipeline")
from pair import RO, EN, read, sasa, paras, flag
sys.stdout.reconfigure(encoding="utf-8")
frag, snip = sys.argv[1], sys.argv[2]
rp = int(sys.argv[3]) if len(sys.argv) > 3 else None
def plain(p): return html.unescape(re.sub(r"<[^>]+>", "", p)).strip()
files = [f for f in os.listdir(RO) if f.endswith(".html") and frag.lower() in f.lower()]
for f in files:
    t = read(os.path.join(RO, f)); s = sasa(t)
    if s is None: continue
    ps = paras(s)
    enf = flag(t, "en")
    hits = [i for i, p in enumerate(ps) if snip.lower() in plain(p).lower() or snip in p] if snip else []
    if rp is not None: hits = [rp-1]
    if not hits: print("##", f, "no hit; EN:", enf); continue
    ept = None
    if enf and os.path.exists(os.path.join(EN, enf)):
        ept = paras(sasa(read(os.path.join(EN, enf))) or "")
    for i in hits:
        print("##", f, "R%d" % (i+1), "EN:", enf)
        print("RO-1:", plain(ps[i-1])[-300:] if i else "")
        print("RO:", plain(ps[i]))
        print("RAW:", ps[i][:1500] if snip not in ps[i] else ps[i][max(0,ps[i].find(snip)-150):ps[i].find(snip)+250])
        if ept:
            for j in range(max(0,i-1), min(len(ept), i+2)):
                print("EN%d:" % (j+1), plain(ept[j])[:900])
        print()
EOF
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py" divano "învesti cu"

# 2026-12-04T00:23:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C divano "sângerii"; $C divinitas "arbitrul"; $C vederea-clara "O e un vis"; $C increderea-intr-un-capat "fugar"

# 2026-12-04T00:23:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C confruntarea-titanilor "Modul meu de a accepta"; $C consideratii-despre-dimensiunea "reinventării sale"; $C privirea-profunda "ținerea lui"; $C dead-or-alive "cazuale"

# 2026-12-04T00:23:25 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C adaosuri "simularea"; $C expresia-artistica "alternând"; $C un-pas-urias "adevăratul să"; $C un-graunte-de-nisip "deținute ulterior"

# 2026-12-04T00:23:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C o-inima-inghetata "să te interpui"; $C o-inima-inghetata "propria lor esență"; $C o-inima-inghetata "noi alte ținte"; $C a-kind-of-magic "piatră grea"

# 2026-12-04T00:23:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C fii-vederea "păstra întotdeauna umbră"; $C dincolo-de-negura "ridica în fața științei"; $C dincolo-de-negura "un plus-valoare"; $C dincolo-de-ceea-ce-poate "asimetrice"

# 2026-12-04T00:23:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C visele "nu se cuvântă"; $C oglinda-leadershipului "te reprezinți"; $C statuia-care "filmează"; $C stigmatul-celor-sortiti-pieirii-II "reperativ"

# 2026-12-04T00:23:55 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro" && grep -o ".\{80\}reperativ.\{60\}" *.html; grep -l "reperativ\|repetitiv" stigmat*; grep -o ".\{100\}repetitiv.\{60\}" stigmat*

# 2026-12-04T00:23:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C stigmatul-celor-haraziti-osandei-II "reperativ"; $C stigmatul-celor-haraziti-osandei-II "" 16; $C captiv-intre "exploatare"; $C scanteia-dintre "exploatare"

# 2026-12-04T00:24:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C puterea-de-vraja "competența agresivă"; $C arta-intre-esenta "Nu poți reușesc"; $C aforisme-si-pareri-bine-slefuite-III "un plin al științei"; $C aforisme-si-pareri-bine-slefuite-II "cel mai câștigat"

# 2026-12-04T00:24:16 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -o ".\{100\}construiesc\|.\{150\}pyramids.\{30\}" aphorisms-and-well-polished-opinions-III.html; cd ../../alte/corectura_pipeline; C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C chemare-la-lumea "neștiutoare"; $C negrul-devoreaza "impresia ini"; $C doar-ochii-tai "pisoiul"

# 2026-12-04T00:24:22 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -o ".\{150\}pyramid.\{20\}" aphorisms-and-well-polished-opinions-III.html; cd ../../alte/corectura_pipeline; C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C pictura-trebuie "facă creadă" | grep -v "^EN.*[^?]$" ; $C oscilatii-in-necunoscut "pregătit să renunți"; $C si-acum-spune-mi "recurentă"

# 2026-12-04T00:24:29 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -il "pyramid" aphorisms*; grep -o "[^>]\{0,150\}science to a higher[^<]\{0,150\}" aphorisms*.html; grep -o "[^>]\{0,30\}part of you wants[^<]\{0,80\}" painting-must-be-seen-through-a-single-window.html

# 2026-12-04T00:24:29 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -o "[^>]\{0,30\}nner conflicts arise[^<]\{0,120\}" painting-must-be-seen-through-a-single-window.html

# 2026-12-04T00:24:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; for a in "un-memento-al-omului|a trăit-o prin" "un-nou-look|vor fi câștigați" "un-loc-in-care|Ci nefiind"; do $C "${a%%|*}" "${a##*|}" | grep -v "^EN" ; done; 

# 2026-12-04T00:24:44 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -o "[^>]\{0,20\}the consequence of an experience[^<]\{0,80\}" a-memento-of-the-man-destined-for-himself.html; grep -o "[^>]\{0,80\}from this positive transformation[^<]\{0,30\}" a-new-look-for-a-new-life.html; grep -o "[^>]\{0,40\}a copyist[^<]\{0,40\}" a-place-where-space-doesn-t-exist.html

# 2026-12-04T00:24:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C un-dar-nepretuit "" 8 | grep -v "^EN7\|^RAW"; $C un-dar-nepretuit "" 9 | grep -v "^EN8\|^RAW\|^RO-1\|^EN10"

# 2026-12-04T00:24:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C o-pictura-nu-poate "c atât de mare" | grep -v "^RAW\|^RO-1"; $C o-pictura-nu-poate "locurile și umbrele" | grep -v "^RAW\|^RO-1"

# 2026-12-04T00:25:01 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; for a in "eu-nu-sunt-pentru-finit|sau măcar armonia" "am-crescut-si-m-am|celebritatea pe traiul" "am-crescut-si-m-am|empatetic" "eu-te-am-creat|absoluitatea" "ma-voi-recunoaste|accelerat la"; do $C "${a%%|*}" "${a##*|}" | grep -v "^RAW\|^RO-1" ; done

# 2026-12-04T00:25:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; for a in "nu-pot-spune|mai superior" "prapastia-lui|te trece în fruntea" "caracterul-favorizeaza|de îi determină" "brand-leadership|pur și simplu și formulele"; do $C "${a%%|*}" "${a##*|}" | grep -v "^RAW\|^RO-1" ; done

# 2026-12-04T00:25:16 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C tremurul-sufletului "" 13 | grep -v "^RAW"; for a in "dumneavoastra-sunteti|drămălui" "dumneavoastra-sunteti|sigură dispărută" "calator-in-timp|tot cuprinzător" "incearca-sa-vezi-leadershipul|asimilat suficiente"; do $C "${a%%|*}" "${a##*|}" | grep -v "^RAW\|^RO-1" ; done

# 2026-12-04T00:25:22 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro" && grep -l "tot cuprinzător" *.html; grep -l "propria sa existență\|propria ta existență" cine-citeste*; grep -o "[^>]\{0,200\}capabil[^<]\{0,100\}" leadershipul-de-doi-bani*.html; ls cu-prea-putin* suveranitatea* de-unde-vine* unde-esti* 2>&1 | head

# 2026-12-04T00:25:28 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; for a in "infaptuirile-cu-adevarat|tot cuprinzător" "leadershipul-de-doi|învățați capabil" "cine-citeste|propria" ; do $C "${a%%|*}" "${a##*|}" | grep -v "^RAW\|^RO-1" ; done

# 2026-12-04T00:25:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C cu-prea-putin "" 4 | grep -v "^RAW\|^RO-1"; for a in "suveranitatea-launtricului.html|câtuși de puțin" "suveranitatea-launtricului.html|propulsor mai puțin" "de-unde-vine|contenește" "unde-esti|aproape perceptibil"; do $C "${a%%|*}" "${a##*|}" | grep -v "^RAW\|^RO-1" ; done

# 2026-12-04T00:25:41 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro" && grep -o "[^>]\{0,200\}mintea-mi con[^<]\{0,100\}" de-unde-vine-acest-sentiment.html; grep -o "[^>]\{0,200\}mind[^<]\{0,100\}" ../en/where-does-this-feeling-come-from.html | grep -i "contain\|stop\|cease" ; ls cu-prea-putin*

# 2026-12-04T00:25:44 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro" && grep -o "[^>]\{0,200\}conține[^<]\{0,100\}\|[^>]\{0,200\}contenește[^<]\{0,100\}" de-unde-vine-acest-sentiment.html; grep -c "" ../../alte/corectura_pipeline/ro_fixes.log; grep "de-unde-vine\|cu-prea-putin" ../../alte/corectura_pipeline/ro_fixes.log

# 2026-12-04T00:25:47 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro" && grep -o "[^>]\{0,200\}minte[^<]\{0,100\}" de-unde-vine-acest-sentiment.html | head; grep -o "[^>]\{0,100\}Asta e, cred[^<]\{0,200\}" cu-prea-putin-ei-au-ajuns-departe.html

# 2026-12-04T00:25:50 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro" && grep -l "contenește" *.html; grep -o "[^>]\{0,200\}contenește[^<]\{0,100\}" *.html | head -3

# 2026-12-04T00:25:57 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C cand-imaginile-se-muta "mintea-mi contenește" | grep -v "^RAW\|^RO-1" | cut -c1-900; grep -o "[^>]\{0,150\}aplicabile numai în orice[^<]\{0,100\}" "/e/Carte/BB/17 - Site Leadership/Principal/ro/"*.html

# 2026-12-04T00:26:02 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal" && grep -o 'flag_lang_en[^"]*"\|href="[^"]*"><img src="index_files/flag_lang_en' ro/puterea-nevazuta-a-unui-condamnat.html; grep -o "[^>]\{0,100\}meticulous thinking[^<]\{0,100\}" en/the-unseen-power-of-a-condemned-man.html; grep -o "[^>]\{0,200\}al Nataliei[^<]\{0,100\}" ro/tema-fatalitatii*.html; grep "al Nataliei" ../alte/corectura_pipeline/ro_fixes.log

# 2026-12-04T00:26:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; for a in "imperiul-sufletului|te înalță, inim" "tronati-in-chip|frișcă" "dorinta-de-autodepasire|surprinsă" "o-regasire|Însămi"; do $C "${a%%|*}" "${a##*|}" | grep -v "^RAW\|^RO-1" | cut -c1-1200; done

# 2026-12-04T00:26:16 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro" && grep -o "\(sunt\|fi\|am fost\|Sunt\) [a-zăâîșț]*\(ă\|ată\|să\|oasă\|tă\)\b" calitatile-unui-lider-dorinta-de-autodepasire.html | head; grep -o "[^ ]* [^ ]* \(surprins[ăa]*\|însumi\|însămi\|Însămi\|Însumi\)" o-regasire-expresiva-intre-doua-existente.html calitatile-unui-lider-dorinta-de-autodepasire.html; grep -o "\(Sunt\|sunt\|fost\) [a-zăâîșț]*\(ă\|t\|s\|r\)\b" o-regasire-expresiva-intre-doua-existente.html | sort | uniq -c

# 2026-12-04T00:26:20 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro" && python -c "
import sys,re;sys.path.insert(0,r'../../alte/corectura_pipeline');from pair import *
sys.stdout.reconfigure(encoding='utf-8')
s=sasa(read('calitatile-unui-lider-dorinta-de-autodepasire.html'))
for i,p in enumerate(paras(s)[:12]):print(i+1,re.sub('<[^>]+>','',p)[:400])"

# 2026-12-04T00:26:23 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; for a in "in-apararea-acuzatului|11" "in-adancul-prapastiilor|12" ; do $C "${a%%|*}" "" "${a##*|}" | grep -v "^RAW\|^RO-1" | cut -c1-1500; done; $C in-numele-trandafirului "redat sentimentului" | grep -v "^RAW\|^RO-1" | cut -c1-1200

# 2026-12-04T00:26:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; for a in "structura-intim|identificări acțiunii" "intrebari-despre-leadership|datorează funcție" "intrebari-despre-leadership|înzestrare al" "sa-ne-amintim|poartă vestă"; do $C "${a%%|*}" "${a##*|}" | grep -v "^RAW\|^RO-1" | cut -c1-1000; done; $C intrebari-despre-leadership.html "" 98 | grep "^RO:\|^EN98"

# 2026-12-04T00:26:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; $C sa-ne-amintim "" 3 | grep "^RO:\|^EN3"; for n in 7 14; do $C viata-de-dincolo-de-experienta "" $n | grep "^RO:\|^EN$n:\|^##"; done

# 2026-12-04T00:26:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; for a in "les-valses|aspirațiile de înalt" "lex-magna|schivnicii" "ochii-cauta|ncet" "experienta-tainei|stins odată" "expresivitatea-montajului|imaginea alternat"; do $C "${a%%|*}" "${a##*|}" | grep -v "^RAW\|^RO-1" | cut -c1-1100; done

# 2026-12-04T00:26:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && C="python C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/ctx.py"; for a in "prima-lege-a-stiintei|nevoit să trăiesc" "creatia-mentala|singur punct" "harta-leadershipului|sigur însoțit"; do $C "${a%%|*}" "${a##*|}" | grep -v "^RAW\|^RO-1" | cut -c1-1300; done; grep -o "Simt nevoia[^<]\{0,100\}" "/e/Carte/BB/17 - Site Leadership/Principal/ro/"prima-lege-a-stiintei*.html

# 2026-12-04T00:27:27 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/AMBIG" && cat > "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/AMBIG/ro_fixes.json" <<'EOF'
[
{"ro":"divano.html","old":"de a-l învesti cu eternal,","new":"de a-l învesti cu eternul,"},
{"ro":"divinitas-ultra-arbitrium.html","old":"relația dintre arbitrul uman","new":"relația dintre arbitriul uman"},
{"ro":"vederea-clara-asculta-numai-de-ochii-care-stiu-sa-vada.html","old":"- O e un vis,","new":"- O, e un vis,"},
{"ro":"increderea-intr-un-capat-uitat-de-lume.html","old":"în ceea ce fugar numim moarte","new":"în ceea ce vulgar numim moarte"},
{"ro":"confruntarea-titanilor.html","old":"frustrare? Modul meu de a accepta","new":"frustrare? Modul tău de a accepta"},
{"ro":"consideratii-despre-dimensiunea-cheie-a-leadershipului.html","old":"efectele reinventării sale","new":"efectele reinventării tale"},
{"ro":"privirea-profunda-descopera-maretia-in-simplitate.html","old":"ținerea lui fiind adesea","new":"ținuta lui fiind adesea"},
{"ro":"dead-or-alive.html","old":"realității cazuale","new":"realității cauzale"},
{"ro":"adaosuri.html","old":"implicarea și simularea unor abilități","new":"implicarea și stimularea unor abilități"},
{"ro":"expresia-artistica.html","old":"exagerând sau alternând semnificațiile","new":"exagerând sau alterând semnificațiile"},
{"ro":"un-pas-urias-spre-orizonturi-inguste.html","old":"subaprecierea, adevăratul să nu capete","new":"subaprecierea, adevărul să nu capete"},
{"ro":"un-graunte-de-nisip-in-nesfarsitul-desert-al-lumilor.html","old":"convingerile deținute ulterior","new":"convingerile deținute anterior"},
{"ro":"o-inima-inghetata-risipita-in-neant.html","old":"reușești să te interpui între lecția","new":"reușești să nu te interpui între lecția"},
{"ro":"o-inima-inghetata-risipita-in-neant.html","old":"propria lor esență","new":"propria lui esență"},
{"ro":"o-inima-inghetata-risipita-in-neant.html","old":"să-și găsească noi alte ținte","new":"să-și găsească noi ținte"},
{"ro":"a-kind-of-magic.html","old":"o piatră grea de o încercare a științei","new":"o piatră grea de încercare a științei"},
{"ro":"fii-vederea-intr-o-lume-oarba.html","old":"ei vor păstra întotdeauna umbră","new":"ei vor rămâne întotdeauna în umbră"},
{"ro":"dincolo-de-negura-alchimiei.html","old":"te poate ridica în fața științei","new":"te poate ridica în fruntea științei"},
{"ro":"dincolo-de-negura-alchimiei.html","old":"să-ți confere un plus-valoare","new":"să-ți confere o plusvaloare"},
{"ro":"dincolo-de-ceea-ce-poate-fi-vazut.html","old":"s-o împărțim în două părți asimetrice","new":"s-o împărțim în două părți simetrice"},
{"ro":"visele.html","old":"opoziției celor ce nu se cuvântă","new":"opoziției celor ce nu se cuvin"},
{"ro":"oglinda-leadershipului.html","old":"ceea ce te reprezinți în viața","new":"ceea ce reprezinți în viața"},
{"ro":"statuia-care-nu-se-insufleteste.html","old":"El filmează într-un domn onorabil","new":"El se afișează drept un domn onorabil"},
{"ro":"stigmatul-celor-haraziti-osandei-II.html","old":"să accentuezi în mod reperativ","new":"să accentuezi în mod repetitiv"},
{"ro":"stigmatul-celor-haraziti-osandei-II.html","old":"să accentueze în mod reperativ","new":"să accentueze în mod repetitiv"},
{"ro":"captiv-intre-datorie-si-dumnezeu.html","old":"etapă de exploatare a unei cauze","new":"etapă de explorare a unei cauze"},
{"ro":"scanteia-dintre-polii-contrastului.html","old":"o dorință de exploatare a realității","new":"o dorință de explorare a realității"},
{"ro":"puterea-de-vraja-a-magicianului.html","old":"competența agresivă","new":"competiția agresivă"},
{"ro":"arta-intre-esenta-si-creatie.html","old":"Nu poți reușesc performanța asta","new":"Nu oricine poate reuși performanța asta"},
{"ro":"aforisme-si-pareri-bine-slefuite-II.html","old":"Liderul cel mai câștigat","new":"Liderul cel mai înzestrat"},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei.html","old":"lucrurile neștiutoare","new":"lucrurile neștiute"},
{"ro":"doar-ochii-tai-stiu-sa-ma-descifreze.html","old":"își caută noi repede de joacă","new":"își caută repede noi jucării"},
{"ro":"pictura-trebuie-vazuta-printr-o-singura-fereastra.html","old":"vrea să facă creadă un lucru","new":"vrea să creadă un lucru"},
{"ro":"oscilatii-in-necunoscut.html","old":"și ceea ce ești pregătit să renunți","new":"și ceea la ce ești pregătit să renunți"},
{"ro":"si-acum-spune-mi-adio.html","old":"următoarea recurentă","new":"următoarea recurență"},
{"ro":"un-memento-al-omului-destinat-lui-insusi.html","old":"pe care a trăit-o prin natura ta","new":"pe care ai trăit-o prin natura ta"},
{"ro":"un-nou-look-pentru-o-noua-viata.html","old":"toți vor fi câștigați din","new":"toți vor avea de câștigat din"},
{"ro":"un-loc-in-care-spatiul-nu-exista.html","old":"Ci nefiind un copist","new":"Iar nefiind un copist"},
{"ro":"un-dar-nepretuit-din-partea-naturii.html","old":"tabloului pe care oricum l-ai descrie, el rămâne","new":"tabloului care, oricum l-ai descrie, rămâne"},
{"ro":"o-pictura-nu-poate-niciodata-sa-arate-aidoma-unui-lucru-din-natura.html","old":"liniilor vizuale c atât de mare","new":"liniilor vizuale e atât de mare"},
{"ro":"o-pictura-nu-poate-niciodata-sa-arate-aidoma-unui-lucru-din-natura.html","old":"pe câtă vreme locurile și umbrele","new":"pe câtă vreme luminile și umbrele"},
{"ro":"eu-nu-sunt-pentru-finit-sunt-pentru-infinit.html","old":"nu cunosc deloc sau măcar armonia","new":"nu cunosc deloc sau aproape deloc armonia"},
{"ro":"am-crescut-si-m-am-inaltat-ca-om-invatat.html","old":"mă implica empatetic","new":"mă implica empatic"},
{"ro":"eu-te-am-creat-in-imaginea-propriei-mele-claritati.html","old":"absoluitatea ei","new":"absolutitatea ei"},
{"ro":"ma-voi-recunoaste-cand-voi-fi-acelasi.html","old":"care s-a accelerat la accelerație","new":"care s-a intensificat la accelerație"},
{"ro":"nu-pot-spune-o-minciuna.html","old":"un nivel mai superior de","new":"un nivel superior de"},
{"ro":"prapastia-lui-boris-eltin.html","old":"de a te trece în fruntea oamenilor","new":"de a trece în fruntea oamenilor"},
{"ro":"caracterul-favorizeaza-succesul.html","old":"de sistemul lor de îi determină","new":"de sistemul lor de valori, îi determină"},
{"ro":"brand-leadership.html","old":"deduce pur și simplu și formulele","new":"deduce pur și simplu din formulele"},
{"ro":"dumneavoastra-sunteti-frumoasa-si-desteapta-dar-va-lasati-in-voia-soartei.html","old":"de a-și drămălui viața","new":"de a-și dramatiza viața"},
{"ro":"dumneavoastra-sunteti-frumoasa-si-desteapta-dar-va-lasati-in-voia-soartei.html","old":"este o sigură dispărută","new":"este o dispărută"},
{"ro":"infaptuirile-cu-adevarat-creatoare-raman-exclusiv-in-grija-omului-creator.html","old":"nici a tot cuprinzător care te identifice","new":"nici atât de cuprinzător încât să te identifice"},
{"ro":"incearca-sa-vezi-leadershipul-in-felul-urmator.html","old":"asimilat suficiente de la viață","new":"asimilat suficient de la viață"},
{"ro":"cine-citeste-dincolo-de-cuvinte-descopera-trairi-din-propria-sa-existenta.html","old":"descoperă trăiri din propria ta existență","new":"descoperă trăiri din propria sa existență"},
{"ro":"leadershipul-de-doi-bani-din-romania.html","old":"oamenilor învățați capabil să","new":"oamenilor învățați capabili să"},
{"ro":"leadershipul-de-doi-bani-din-romania.html","old":"(a cărui fundal","new":"(al cărei fundal"},
{"ro":"suveranitatea-launtricului.html","old":"e câtuși de puțin necesar","new":"e cel puțin necesar"},
{"ro":"suveranitatea-launtricului.html","old":"un propulsor mai puțin dinamic și capabil","new":"un propulsor mai dinamic și capabil"},
{"ro":"cand-imaginile-se-muta-in-atentia-ochiului-mintii.html","old":"mintea-mi contenește sensuri","new":"mintea-mi conține sensuri"},
{"ro":"unde-esti.html","old":"devine aproape perceptibilă","new":"devine aproape imperceptibilă"},
{"ro":"puterea-nevazuta-a-unui-condamnat.html","old":"aplicabile numai în orice situații","new":"aplicabile în orice situații"},
{"ro":"tema-fatalitatii-implacabile-a-destinului-in-filmul-lui-eisenstein.html","old":"Apoi albul inunda","new":"Apoi albul inundă"},
{"ro":"imperiul-sufletului.html","old":"Inimă te înalță, inimă te coboară","new":"Inima te înalță, inima te coboară"},
{"ro":"tronati-in-chip-de-isus-pe-golgota-cinematografiei.html","old":"Torțe cu frișcă","new":"Torte cu frișcă"},
{"ro":"calitatile-unui-lider-dorinta-de-autodepasire.html","old":"Aș fi surprinsă","new":"Aș fi surprins"},
{"ro":"o-regasire-expresiva-intre-doua-existente.html","old":"la Eu Însămi","new":"la Eu Însumi"},
{"ro":"in-numele-trandafirului.html","old":"imposibil de redat sentimentului","new":"imposibil de redat sentimentul"},
{"ro":"structura-intim-emotionala.html","old":"tipul \"maturizării, pe fundalul unei identificări acțiunii","new":"tipul \"maturizării\", pe fundalul unei identificări a acțiunii"},
{"ro":"intrebari-despre-leadership.html","old":"se datorează funcție de responsabilitățile specifice funcției tale și de nivelul","new":"se datorează responsabilităților specifice funcției tale și nivelului"},
{"ro":"intrebari-despre-leadership.html","old":"procesul de înzestrare al viitorilor","new":"procesul de înzestrare a viitorilor"},
{"ro":"les-valses-de-vienne.html","old":"aspirațiile de înalt spre","new":"aspirațiile înalte spre"},
{"ro":"lex-magna-operis.html","old":"în schivnicii haine","new":"în schivnicești haine"},
{"ro":"ochii-cauta-cu-infrigurare-esenta-trairii-autentice.html","old":"izbăvește-ncet","new":"izbește-ncet"},
{"ro":"harta-leadershipului.html","old":"vei fi sigur însoțit de maeștrii","new":"vei fi singur, neînsoțit de maeștrii"}
]
EOF
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/AMBIG/ro_fixes.json | grep -v ": OK$"

# 2026-12-04T00:27:54 | 
cat > "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/en_fix.py" <<'EOF'
import os, shutil, sys, json
sys.stdout.reconfigure(encoding="utf-8")
EN = r"E:\Carte\BB\17 - Site Leadership\Principal\en"
BK = r"E:\Carte\BB\17 - Site Leadership\backup_en_inainte_de_corectura"
fixes = json.load(open(sys.argv[1], encoding="utf-8"))
for fn, old, new in fixes:
    p = os.path.join(EN, fn)
    if not os.path.exists(p): print("NOFILE", fn); continue
    t = open(p, "rb").read().decode("utf-8")
    c = t.count(old)
    if c != 1: print("COUNT", c, fn, "|", old); continue
    b = os.path.join(BK, fn)
    if not os.path.exists(b): shutil.copy2(p, b)
    open(p, "wb").write(t.replace(old, new, 1).encode("utf-8"))
    print("OK", fn, "|", new)
EOF
cat > "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/en_fixes.json" <<'EOF'
[
["divinitas-ultra-arbitrium.html","the relationship between the human arbiter and the divine decision","the relationship between human will and the divine decision"],
["confidence-in-an-end-forgotten-by-the-world.html","in what we fleetingly call death","in what we commonly call death"],
["confrontation-of-the-titans.html","Does my way of accepting daily life","Does your way of accepting daily life"],
["considerations-on-the-key-dimension-of-leadership.html","amplify the effects of its reinvention","amplify the effects of your reinvention"],
["additions.html","involvement and simulation of practical skills","involvement and stimulation of practical skills"],
["artistic-expression.html","exaggerating or alternating the meanings","exaggerating or altering the meanings"],
["a-grain-of-sand-in-the-endless-desert-of-the-worlds.html","cancel your subsequently held beliefs","cancel your previously held beliefs"],
["a-frozen-heart-scattered-in-nothingness.html","when you manage to interpose yourself between","when you manage not to interpose yourself between"],
["a-frozen-heart-scattered-in-nothingness.html","his own being, their own essence","his own being, his own essence"],
["a-frozen-heart-scattered-in-nothingness.html","he needs to find other new targets","he needs to find new targets"],
["a-kind-of-magic.html","Magic, a heavy stone of a trial of science,","Magic, a heavy touchstone of science,"],
["beyond-the-mists-of-alchemy.html","that can raise you before science","that can raise you to the forefront of science"],
["beyond-what-can-be-seen.html","divide it into two asymmetrical parts","divide it into two symmetrical parts"],
["the-stigma-of-those-destined-for-doom-II.html","what you want to emphasize, in a landmark-setting way, in the confrontation","what you want to emphasize repeatedly in the confrontation"],
["the-stigma-of-those-destined-for-doom-II.html","man can emphasize, in a landmark-setting way, the inevitable","man can repeatedly emphasize the inevitable"],
["captive-between-duty-and-god.html","a stage of exploiting a cause","a stage of exploring a cause"],
["the-spark-between-the-contrast-poles.html","a desire to exploit reality","a desire to explore reality"],
["the-spell-binding-power-of-the-magician.html","aggressive competence","aggressive competition"],
["aphorisms-and-well-polished-opinions-II.html","The most accomplished leader lends","The most gifted leader lends"],
["call-to-the-unknown-world-of-science.html","towards unknowing things","towards unknown things"],
["a-painting-can-never-look-like-something-from-nature.html","the base of the lines of sight C is so large","the base of the lines of sight is so large"],
["a-painting-can-never-look-like-something-from-nature.html","while the places and shadows in","while the lights and shadows in"],
["I-will-recognize-myself-when-i-will-be-the-same.html","which sped up as it accelerated","which grew louder as it accelerated"],
["character-favors-success.html","well regulated by their system, cause them","well regulated by their value system, cause them"],
["brand-leadership.html","which we cannot simply deduce, along with the formulas","which we cannot simply deduce from the formulas"],
["whoever-reads-beyond-words-discovers-experiences-from-his-own-existence.html","discover experiences from your own existence","discover experiences from their own existence"],
["the-sovereignty-of-the-voice-within.html","a less dynamic propeller, capable of","a more dynamic propeller, capable of"],
["where-are-you.html","becomes almost perceptible if","becomes almost imperceptible if"],
["enthroned-as-jesus-on-the-golgotha-of-cinema.html","Torches with whipped cream","Cakes with whipped cream"],
["the-eyes-eagerly-search-for-the-essence-of-authentic-living.html","a whip that slowly delivers, punishingly","a whip that strikes slowly, punishingly"],
["the-map-of-leadership.html","and you will surely be accompanied by the masters","and you will be alone, no longer accompanied by the masters"]
]
EOF
python "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/en_fix.py" "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/en_fixes.json"

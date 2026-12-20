# 2026-11-26T16:11:49 | Replace Silveștri→Silvestri in RO and EN article bodies
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python - <<'PYEOF'
import os,re,shutil,datetime
base=r"E:\Carte\BB\17 - Site Leadership"
reps=[("Silveștri","Silvestri"),("Silve&#537;tri","Silvestri"),("Silve&#351;tri","Silvestri"),("SIlvestri","Silvestri"),("SIlveștri","Silvestri"),
      ("Silvia Mariana Br&#259;escu","Mariana Br&#259;escu Silvestri"),("Silvia Mariana Brăescu","Mariana Brăescu Silvestri")]
for lang,bk in (("ro","backup_ro_inainte_de_corectura"),("en","backup_en_inainte_de_corectura")):
    d=os.path.join(base,"Principal",lang)
    for fn in os.listdir(d):
        if not fn.endswith(".html"): continue
        p=os.path.join(d,fn); t=open(p,"rb").read().decode("utf-8",errors="strict")
        m=re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->",t,re.S)
        if not m: continue
        s=m.group(1); s2=s
        for a,b in reps: s2=s2.replace(a,b)
        if s2!=s:
            b=os.path.join(base,bk,fn)
            if not os.path.exists(b): shutil.copy2(p,b)
            open(p,"wb").write((t[:m.start(1)]+s2+t[m.end(1):]).encode("utf-8"))
            print(lang,fn)
            if lang=="ro":
                open("ro_fixes.log","a",encoding="utf-8").write("%s\t%s\tSilveștri\t->\tSilvestri\n"%(datetime.datetime.now().isoformat(timespec="seconds"),fn))
PYEOF
grep -l "Silveștri\|Silvia Mariana" "/e/Carte/BB/17 - Site Leadership/Principal/ro/"*.html "/e/Carte/BB/17 - Site Leadership/Principal/en/"*.html | head

# 2026-12-03T02:07:19 | Narrow quote-skipping rule; log skipped public-domain quotes
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python - <<'PYEOF'
p='INSTRUCTIONS.md'; t=open(p,encoding='utf-8').read()
t=t.replace("""Leave such paragraphs unchanged (omit them from the JSON) and list them in your report.""","""Leave such paragraphs unchanged (omit them from the JSON) and list them in your report.
This applies ONLY to song lyrics and long quotes from modern copyrighted works. Quotes from public-domain classics
(authors who died before ~1955: e.g. Creangă, Eminescu, Vlahuță, Dumas, Hugo, Verne, Hauff, Tolstoy, Dostoevsky, Shakespeare,
Goethe, Wells, Eisenstein's own texts) must be corrected normally like any other paragraph. In modern quotes you may still
fix a short clear mistranslation inside one sentence.""")
open(p,'w',encoding='utf-8').write(t)
PYEOF
echo "- RETRADUCERE citate domeniu public sarite: to-see-what-really-matters-when-others-are-blind (Creanga, Harap Alb E1-E23), tombstone E1-E4 (Dumas), time-spent-in-the-shadows E1-E3 (Hugo), towards-his-new-night E8 (Dumas); to-truly-rule E5 eroare ('cities North of Udji')" >> de_verificat.md

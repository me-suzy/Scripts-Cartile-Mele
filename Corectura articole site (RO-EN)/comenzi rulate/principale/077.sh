# 2026-12-02T21:25:06 | Add lyrics rule to agent instructions
cat >> "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/INSTRUCTIONS.md" <<'EOF'

## Song lyrics / long verbatim quotes
Do not reproduce or rewrite paragraphs that consist mainly of song lyrics or long verbatim quotes from published works
(this can block your output). Leave such paragraphs unchanged (omit them from the JSON) and list them in your report.
EOF

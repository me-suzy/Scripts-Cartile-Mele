# 2026-12-02T21:19:09 | Save pipeline location/status memory
M="/c/Users/necul/.claude/projects/E--Carte-BB-17---Site-Leadership-alte-Ionel-Balauta-Aryeht-Task-1---Traduce-tot-site-ul-Doar-Google-Web-Andreea-Meditatii-2023-Schimba-numerele-HTML-categorii-in-Principal-2022/memory"; cat > "$M/corectura-pipeline-location.md" <<'EOF'
---
name: corectura-pipeline-location
description: Where the EN/RO proofreading pipeline (scripts, batches, corrections, logs) lives — never in the session scratchpad
metadata:
  type: project
---
The EN-vs-RO proofreading pipeline lives in `E:\Carte\BB\17 - Site Leadership\alte\corectura_pipeline` (pair/extract/show/apply/ro_fix.py, INSTRUCTIONS.md for subagents, batches/, corrections/, ro_fixes.log). Backups: `E:\Carte\BB\17 - Site Leadership\backup_en_inainte_de_corectura` and `..._ro_...`.

**Why:** the first copy lived in a session scratchpad and was wiped between sessions (2026-12-02), losing batch snapshots and logs; the backup folders also disappeared.

**How to apply:** keep all state there. Status 2026-12-02: old batches 1–110 done (EN corrected; RO typo pass only from batch 73); remaining articles re-extracted as R001–R025. Pending after that: RO-only typo pass for old batches 1–72, class/tag alignment (tagcheck), paragraph reorders, diacritics restoration for RO articles without diacritics. Related: [[en-correction-follows-ro-and-fixes-ro-typos]].
EOF
echo "- [Proofreading pipeline location & status](corectura-pipeline-location.md) — alte/corectura_pipeline; batches R001–R025 remaining; pending final passes" >> "$M/MEMORY.md"

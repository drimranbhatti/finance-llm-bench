#!/bin/bash
cd "$(dirname "$0")"; export PATH="/Applications/Ollama.app/Contents/Resources:$PATH"
MODELS="${@:-qwen3.5:9b}"
for m in $MODELS; do
  safe=$(echo "$m" | tr ':/' '__'); mkdir -p "outputs/$safe"
  for f in tasks/*.txt; do
    t=$(basename "$f" .txt); echo "== $m : $t"; s=$(date +%s)
    ollama run "$m" --hidethinking < "$f" > "outputs/$safe/$t.md" 2>/dev/null
    e=$(( $(date +%s) - s )); echo "$m,$t,,,$e," >> scores.csv; echo "   done in ${e}s"
  done
done
echo "All done."

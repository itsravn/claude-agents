#!/usr/bin/env bash
# Ajanları ve yönlendirme kurallarını ~/.claude altına kurar (macOS / Linux).
# Tekrar çalıştırmak güvenlidir: eski kurulumun üzerine yazar.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
START='<!-- claude-agents:start -->'
END='<!-- claude-agents:end -->'

mkdir -p "$CLAUDE_DIR/agents"
cp "$REPO_DIR"/agents/*.md "$CLAUDE_DIR/agents/"
echo "Ajanlar kopyalandı: $CLAUDE_DIR/agents"

TARGET="$CLAUDE_DIR/CLAUDE.md"
touch "$TARGET"
# Eski bloğu çıkar, sondaki boş satırları kırp, yeni bloğu sona ekle
kept="$(awk -v s="$START" -v e="$END" '
  $0 == s {skip=1; next}
  $0 == e {skip=0; next}
  !skip {print}
' "$TARGET")"
{
  if [ -n "$kept" ]; then
    printf '%s\n\n' "$kept"
  fi
  cat "$REPO_DIR/global/CLAUDE.md"
} > "$TARGET.tmp"
mv "$TARGET.tmp" "$TARGET"
echo "Yönlendirme kuralları eklendi: $TARGET"
echo "Bitti. Açık Claude Code oturumlarını yeniden başlatın."

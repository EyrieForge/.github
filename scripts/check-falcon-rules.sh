#!/usr/bin/env bash
# Checks that the shared Falcon rules in AGENTS.md match their source in EyrieForge/.github.
#   scripts/check-falcon-rules.sh          exit 1 and show the difference if they drifted
#   scripts/check-falcon-rules.sh --fix    replace the section with the current source
# Exit codes: 0 up to date (or fixed), 1 drifted, 2 cannot check.
set -euo pipefail

SOURCE_URL="${FALCON_RULES_URL:-https://raw.githubusercontent.com/EyrieForge/.github/main/agents/falcon-rules.md}"
BEGIN='<!-- BEGIN falcon-rules -->'
END='<!-- END falcon-rules -->'
HEADING='## Falcon contribution rules'

fail() { echo "$*" >&2; exit 2; }

fix=false
case "${1:-}" in
  "") ;;
  --fix) fix=true ;;
  *) fail "usage: $0 [--fix]" ;;
esac
[[ $# -le 1 ]] || fail "usage: $0 [--fix]"

cd "$(git rev-parse --show-toplevel)"
file=AGENTS.md
[[ -f $file ]] || fail "$file not found at the repository root"
if grep -q $'\r' "$file"; then
  fail "$file has CRLF line endings; convert it to LF first"
fi

begin_line=$(grep -nxF "$BEGIN" "$file" | cut -d: -f1 || true)
end_line=$(grep -nxF "$END" "$file" | cut -d: -f1 || true)
if [[ $(wc -w <<<"$begin_line") -ne 1 || $(wc -w <<<"$end_line") -ne 1 ]] \
  || (( begin_line >= end_line )); then
  fail "$file must contain one line '$BEGIN' followed later by one line '$END'"
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL "$SOURCE_URL" -o "$tmp/source.md" || fail "cannot download the rules from $SOURCE_URL"
[[ $(head -n 1 "$tmp/source.md") == "$HEADING" ]] \
  || fail "$SOURCE_URL does not start with '$HEADING'; refusing to use it"

sed -n "$((begin_line + 1)),$((end_line - 1))p" "$file" > "$tmp/current.md"

if cmp -s "$tmp/source.md" "$tmp/current.md"; then
  echo "Falcon rules in $file are up to date."
  exit 0
fi

if $fix; then
  {
    head -n "$begin_line" "$file"
    cat "$tmp/source.md"
    [[ -z $(tail -c 1 "$tmp/source.md") ]] || echo
    tail -n "+$end_line" "$file"
  } > "$tmp/new.md"
  cp "$tmp/new.md" "$file"
  echo "Falcon rules in $file updated from $SOURCE_URL."
  exit 0
fi

echo "Falcon rules in $file differ from $SOURCE_URL:" >&2
diff -u --label "$file" --label source "$tmp/current.md" "$tmp/source.md" >&2 || true
echo "Run scripts/check-falcon-rules.sh --fix to update them." >&2
exit 1

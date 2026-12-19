#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
python=${PYTHON:-python3}
scratch=$(mktemp -d "${TMPDIR:-/tmp}/math-punctuation-demo.XXXXXX")
trap 'rm -rf -- "$scratch"' EXIT HUP INT TERM
mkdir "$scratch/notes" "$scratch/backups"
cat > "$scratch/notes/example.md" <<'EOF'
由 $f(x,y)=x^2+y^2$, 可得 $f(1,2)=5$。
EOF
cp "$scratch/notes/example.md" "$scratch/before.md"
"$python" "$root/normalize_math_vault.py" "$scratch/notes" --profile zh-math --dry-run --report "$scratch/preview.md"
cmp "$scratch/before.md" "$scratch/notes/example.md"
"$python" "$root/normalize_math_vault.py" "$scratch/notes" --profile zh-math --apply --backup-dir "$scratch/backups" --report "$scratch/applied.md"
cat > "$scratch/expected.md" <<'EOF'
由 $f(x,y)=x^2+y^2$，可得 $f(1,2)=5$．
EOF
cmp "$scratch/expected.md" "$scratch/notes/example.md"
printf '\nActual change:\n'
diff -u -L before -L after "$scratch/before.md" "$scratch/notes/example.md" || test "$?" -eq 1
set -- "$scratch/backups/"*.zip
test "$#" -eq 1 && test -f "$1"
"$python" "$root/restore_math_vault.py" "$scratch/notes" "$1"
cmp "$scratch/expected.md" "$scratch/notes/example.md"
"$python" "$root/restore_math_vault.py" "$scratch/notes" "$1" --apply
cmp "$scratch/before.md" "$scratch/notes/example.md"
printf '\nOriginal note restored byte for byte.\n'

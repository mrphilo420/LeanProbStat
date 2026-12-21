#!/usr/bin/env bash
# Test audit-runner exit states without compiling Mathlib.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/scripts" "$tmp/verify" "$tmp/bin"
cp "$root/scripts/verify.sh" "$tmp/scripts/"
printf '#print axioms one\n#print axioms two\n' > "$tmp/verify/AxiomAudit.lean"
cat >"$tmp/bin/lake" <<'MOCK'
#!/usr/bin/env bash
if [[ "$1" == build ]]; then
  [[ "$VERIFY_MODE" != build-fail ]]
  exit
fi
[[ "$*" == 'env lean verify/AxiomAudit.lean' ]] || exit 98
case "$VERIFY_MODE" in
  command-fail) echo "unavailable toolchain"; exit 23;;
  empty) exit 0;;
  partial) echo "'one' does not depend on any axioms";;
  standard) printf "'one' depends on axioms: [propext,\n  Classical.choice, Quot.sound]\n"; echo "'two' does not depend on any axioms";;
  sorry) echo "'one' depends on axioms: [sorryAx]"; echo "'two' does not depend on any axioms";;
  unexpected) echo "'one' depends on axioms: [OtherOracle]"; echo "'two' does not depend on any axioms";;
  *) exit 99;;
esac
MOCK
chmod +x "$tmp/bin/lake"
for mode in command-fail empty partial standard sorry unexpected build-fail; do
  args=()
  [[ "$mode" != build-fail ]] || args+=(--build)
  status=0
  output=$(PATH="$tmp/bin:$PATH" VERIFY_MODE=$mode     bash "$tmp/scripts/verify.sh" "${args[@]}" 2>&1) || status=$?
  case "$mode:$status" in
    standard:0|command-fail:23|empty:1|partial:1|sorry:1|unexpected:1|build-fail:1)
      printf 'PASS %s (%s)\n' "$mode" "$status";;
    *) printf 'FAIL %s (%s)\n%s\n' "$mode" "$status" "$output" >&2; exit 1;;
  esac
done

# The missing executable should fail before awk/grep are needed.
status=0
output=$(PATH="$tmp/no-lake" "$BASH" -c '
  dirname() { printf "%s\n" "${1%/*}"; }
  source "$1"
' "$tmp/scripts/verify.sh" "$tmp/scripts/verify.sh" 2>&1) || status=$?
[[ "$status" == 1 && "$output" == *'lake not found'* ]] || {
  printf 'FAIL missing lake (%s)\n%s\n' "$status" "$output" >&2; exit 1;
}
echo "PASS missing lake (1)"

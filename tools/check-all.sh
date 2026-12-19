#!/bin/bash
# For maintainers: checks that every solution builds and passes its tests, and that every exercise
# fails as it is handed out. Give chapters or exercises to check only those, as in `tools/check-all.sh 00_intro`.
#
# It needs RATTLE_HOME and a built compiler, as ./rattlings does, and prints a line for each exercise.
# With LOGS set to a folder, it keeps there what each build printed, as NAME.solution.txt and NAME.exercise.txt.
# Read the second of each to see that the exercise fails for the reason that it teaches.

set -uo pipefail
cd "$(dirname "$0")/.."

: "${RATTLE_HOME:?Set RATTLE_HOME to your checkout of Rattle}"
command -v bazel > /dev/null || [ ! -x "$HOME/.local/bin/bazel" ] || PATH=$HOME/.local/bin:$PATH
options=("--override_module=rattle=$RATTLE_HOME/rattle" --ui_event_filters=-info,-debug --noshow_progress)
if compgen -G "$RATTLE_HOME/rattle/build/checked/*.tar" > /dev/null; then
  options+=(--define checked=take)
fi

log=$(mktemp -d)
trap 'rm -rf "$log"' EXIT
failures=0

# passes FOLDER: whether its build is proved and its tests pass.
passes() {
  local command=build
  ! grep -rqs --include=BUILD.bazel '^rattle_test(' "$1" || command=test
  bazel "$command" "${options[@]}" "//$1/..." > "$log/output" 2>&1
}

# keep CHAPTER/NAME KIND: saves the last build's output, if LOGS says where.
keep() {
  [ -z "${LOGS:-}" ] || { mkdir -p "$LOGS"; cp "$log/output" "$LOGS/${1##*/}.$2.txt"; }
}

report() {
  echo "FAIL  $1: $2"
  sed 's/^/      /' "$log/output" | tail -40
  failures=$((failures + 1))
}

for exercise in $(grep -v -e '^#' -e '^$' exercises/order.txt); do
  if [ $# != 0 ] && ! printf '%s\n' "$@" | grep -qx -e "${exercise%%/*}" -e "${exercise##*/}"; then
    continue
  fi
  for file in BUILD.bazel hint.md; do
    [ -f "exercises/$exercise/$file" ] || { echo "FAIL  $exercise: exercises/$exercise/$file is missing"; failures=$((failures + 1)); }
  done
  [ -d "solutions/$exercise" ] || { echo "FAIL  $exercise: it has no solution"; failures=$((failures + 1)); continue; }

  if passes "solutions/$exercise"; then
    keep "$exercise" solution
    if passes "exercises/$exercise"; then
      report "$exercise" "the exercise passes as it is handed out"
    else
      echo "ok    $exercise"
    fi
    keep "$exercise" exercise
  else
    keep "$exercise" solution
    report "$exercise" "the solution doesn't pass"
  fi
done

# An exercise that order.txt lacks would never be given.
for folder in exercises/*/*/; do
  folder=${folder#exercises/}
  grep -qx "${folder%/}" exercises/order.txt || { echo "FAIL  ${folder%/}: exercises/order.txt doesn't list it"; failures=$((failures + 1)); }
done

[ "$failures" = 0 ] && echo "Every exercise that was checked is as it should be." || { echo "$failures failed."; exit 1; }

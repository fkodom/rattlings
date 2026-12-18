#!/bin/bash
# For maintainers: checks the AnTT of an exercise's specs/ with AnTT alone, which takes seconds and needs no
# compiler. Give the folders of crates, as in `tools/check-specs.sh solutions/07_specs/specs1`.
#
# It checks specs/, lemmas/ and the files of proofs/ that cite no goal. It can't check what imports a module
# that only the compiler writes (the crate's `types`, `needs` or `given`) or another crate's specs, such as
# `Rattle.core.specs`. Only ./rattlings or tools/check-all.sh checks an exercise as a whole.
#
# It needs RATTLE_HOME, and AnTT's own command. Rattle's bootstrap leaves that at the path below, and so does
# `cargo build --release -p antt` in $RATTLE_HOME/antt, under target/. ANTT names another one.

set -euo pipefail
cd "$(dirname "$0")/.."

: "${RATTLE_HOME:?Set RATTLE_HOME to your checkout of Rattle}"
antt=${ANTT:-$RATTLE_HOME/rattle/build/cargo/release/antt}
[ -x "$antt" ] || { echo "error: there is no $antt, so set ANTT to AnTT's command" >&2; exit 2; }
[ $# != 0 ] || { echo "usage: tools/check-specs.sh FOLDER..." >&2; exit 2; }

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
# AnTT trusts its cache, so each run starts a new one.
export ANTT_CACHE_DIR=$work/cache
failures=0

for folder; do
  folder=${folder%/}
  crate=${folder##*/}
  project=$work/$crate
  rm -rf "$project"
  mkdir -p "$project/src"
  [ -f "$folder/specs/Lib.antt" ] || { echo "skip  $folder: it has no specs/Lib.antt"; continue; }

  # The crate's specs are the module Rattle.CRATE.specs, and lemmas/ is below its module Lemmas.
  cp "$folder/specs/Lib.antt" "$project/src/specs.antt"
  mkdir -p "$project/src/specs/Lemmas"
  (cd "$folder/specs" && find . -name '*.antt' ! -path ./Lib.antt -exec cp --parents {} "$project/src/specs" \;)
  if [ -d "$folder/lemmas" ]; then
    (cd "$folder/lemmas" && find . -name '*.antt' -exec cp --parents {} "$project/src/specs/Lemmas" \;)
  fi
  echo 'pub mod specs' > "$project/src/Lib.antt"

  # A file of proofs/ that cites no goal is the module Rattle.CRATE.crate.proofs.NAME.
  lemmas=$(grep -L ThisTarget "$folder"/proofs/*.antt 2> /dev/null | grep -v -e '/Lib.antt$' -e '/Invariants.antt$' || true)
  if [ "$lemmas" ]; then
    mkdir -p "$project/src/crate/proofs"
    echo 'pub mod crate' >> "$project/src/Lib.antt"
    echo 'pub mod proofs' > "$project/src/crate.antt"
    for file in $lemmas; do
      cp "$file" "$project/src/crate/proofs/"
      echo "pub mod $(basename "$file" .antt)" >> "$project/src/crate/proofs.antt"
    done
  fi

  cat > "$project/antt-project.json" <<JSON
{"name": "Mounted_$crate", "mounts": {"Rattle.$crate": ".", "RattleGenerated": "$RATTLE_HOME/rattle/logic/generated",
 "std": "$RATTLE_HOME/antt/lib", "native": "$RATTLE_HOME/antt/lib/native"}, "native-extensions": ["nat", "char", "string"]}
JSON

  # Another crate's specs, and this crate's `types`, exist only once the compiler has written them.
  others=$(grep -rhoE '\bRattle\.[A-Za-z0-9_]+(\.types)?' "$project/src" | grep -vx "Rattle\.$crate" | sort -u | tr '\n' ' ' || true)
  if [ "$others" ]; then
    echo "skip  $folder: it imports ${others% }, which only the compiler provides"
    continue
  fi

  if (cd "$project" && "$antt" check src) > "$work/output" 2>&1; then
    echo "ok    $folder"
  else
    echo "FAIL  $folder"
    sed 's/^/      /' "$work/output"
    failures=$((failures + 1))
  fi
done

[ "$failures" = 0 ] || { echo "$failures failed."; exit 1; }

#!/bin/bash
# Fetches a prebuilt Rattle compiler, so that you needn't build one, which takes hours:
#
#     export RATTLE_HOME=/where/you/keep/rattle
#     tools/setup.sh
#
# If RATTLE_HOME has no checkout of Rattle yet, this clones one there, at the commit that the
# compiler was built from. Then it downloads three files from a release of Rattlings, checks them
# against the sums below, and puts them where a build from source would:
#
#   - build/rattle, the compiler;
#   - build/checked, the proof results of Rattle's logic and library, which a build then takes
#     in place of checking them again. `tools/setup.sh --no-proofs` leaves these out, and then
#     your first build checks them itself, which took 8 minutes and 16 GiB of memory on 4 cores;
#   - build/notices, the licenses of all that the two hold.
#
# The builds also need Bazelisk under the name `bazel`. If you have no `bazel`, this fetches
# Bazelisk too, as ~/.local/bin/bazel, and checks it against its sum.
#
# The release is unofficial. Rattlings' maintainers built it from Rattle's source with Rattle's
# own bootstrap.sh, and Rattle's authors had no part in it. To trust nothing but the source,
# build the compiler yourself, as the README says.

set -euo pipefail

# The commit of Rattle that the release was built from, the release, and the sums of its files.
commit=3237c1496bb7566637d2bacf51c67d8c984d4e56
release=https://github.com/fkodom/rattlings/releases/download/rattle-3237c14
sum_of_compiler=63fec5fbb83808bc408cfe70dacb4e4e0df0deb0efd7893018cbf9ebdb784510
sum_of_proofs=c6832fc8e27914c4fc7a74ac82f384bcda247e42482d79aee85644901ae75873
sum_of_notices=e09fe3d7d359b9ba89a4c1a4dcf183e261f7fd900dd50fafb5acf6f0554b1261
# The compiler itself, once it is unpacked.
sum_of_rattle=f33002fbf311d44a0c1d4df229dbcbed5bdb06e401a992fb12f615fdc35747e0
# Bazelisk, which fetches the Bazel that .bazelversion names.
bazelisk=https://github.com/bazelbuild/bazelisk/releases/download/v1.31.0/bazelisk-linux-amd64
sum_of_bazelisk=37c6c243a5a0d2cb6a16a74012c108c47ae9eb5c0455251881e66e7f393a4ce1

fail() {
  echo "setup.sh: $1" >&2
  exit 1
}

proofs=yes
case "${1:-}" in
  "") ;;
  --no-proofs) proofs=no ;;
  *) fail "usage: tools/setup.sh [--no-proofs]" ;;
esac

[ -n "${RATTLE_HOME:-}" ] || fail "set RATTLE_HOME to where your checkout of Rattle is, or should be"
[ "$(uname -sm)" = "Linux x86_64" ] || fail "Rattle only supports x86-64 Linux, and this is $(uname -sm)"
grep -qw avx2 /proc/cpuinfo || fail "Rattle needs a CPU with AVX2, which this one lacks"
for tool in git curl xz tar sha256sum; do
  command -v "$tool" > /dev/null || fail "this needs $tool, which isn't installed"
done

# The compiler and the proof results fit one commit of Rattle's source, and no other.
if [ ! -e "$RATTLE_HOME" ] || [ -z "$(ls -A "$RATTLE_HOME")" ]; then
  echo "Cloning Rattle into $RATTLE_HOME"
  git clone --quiet https://github.com/anthropics/rattle.git "$RATTLE_HOME"
  git -C "$RATTLE_HOME" checkout --quiet --detach "$commit"
fi
[ -d "$RATTLE_HOME/rattle" ] || fail "$RATTLE_HOME isn't a checkout of Rattle: it has no folder rattle"
found=$(git -C "$RATTLE_HOME" rev-parse HEAD 2> /dev/null) || fail "$RATTLE_HOME isn't a Git checkout, so nothing says which commit of Rattle it is"
[ "$found" = "$commit" ] || fail "the release was built from Rattle's commit ${commit:0:7}, and $RATTLE_HOME is at ${found:0:7}.
Check that commit out (git -C \"\$RATTLE_HOME\" checkout $commit), or build the compiler from source."

build=$RATTLE_HOME/rattle/build
mkdir -p "$build"
if [ -e "$build/rattle" ] && ! echo "$sum_of_rattle  $build/rattle" | sha256sum --check --status; then
  fail "$build/rattle is another compiler than the release's. Keep it, and you need nothing from here.
Or move it away, and run this again."
fi

work=$(mktemp -d "$build/setup.XXXXXX")
trap 'rm -rf "$work"' EXIT

# fetch FILE SUM [ADDRESS]: downloads a file, from the release unless an address says otherwise,
# and stops unless it is the one that was released.
fetch() {
  echo "Downloading $1"
  curl --fail --location --silent --show-error --retry 3 --output "$work/$1" "${3:-$release/$1}"
  echo "$2  $work/$1" | sha256sum --check --status || fail "$1 isn't the file that was released, so it wasn't used"
}

if [ ! -e "$build/rattle" ]; then
  fetch rattle-x86_64-linux.xz "$sum_of_compiler"
  xz --decompress --stdout "$work/rattle-x86_64-linux.xz" > "$work/rattle"
  echo "$sum_of_rattle  $work/rattle" | sha256sum --check --status || fail "the compiler didn't unpack as it should"
  chmod +x "$work/rattle"
  mv "$work/rattle" "$build/rattle"
fi

fetch notices.tar.gz "$sum_of_notices"
rm -rf "$build/notices"
tar --extract --gzip --no-same-owner --file "$work/notices.tar.gz" --directory "$build"

if [ "$proofs" = yes ]; then
  fetch checked.tar.xz "$sum_of_proofs"
  echo "Unpacking the proof results, which take 3 GB"
  rm -rf "$build/checked"
  tar --extract --xz --no-same-owner --file "$work/checked.tar.xz" --directory "$build"
fi

"$build/rattle" --help > /dev/null 2>&1 || fail "the compiler is in place, but it doesn't run on this machine"

echo
echo "Rattle's compiler is at $build/rattle."
if compgen -G "$build/checked/*.tar" > /dev/null; then
  echo "Builds take the proofs of Rattle's logic and library from $build/checked, unchecked."
else
  echo "Your first build checks Rattle's logic and library, which takes a while."
fi

# ./rattlings looks in ~/.local/bin too, so this works even where that folder isn't on the PATH yet.
if ! command -v bazel > /dev/null && [ ! -x "$HOME/.local/bin/bazel" ]; then
  fetch bazelisk-linux-amd64 "$sum_of_bazelisk" "$bazelisk"
  mkdir -p "$HOME/.local/bin"
  chmod +x "$work/bazelisk-linux-amd64"
  mv "$work/bazelisk-linux-amd64" "$HOME/.local/bin/bazel"
  echo "Bazelisk is at $HOME/.local/bin/bazel."
fi
command -v gcc > /dev/null || echo "You still need gcc, which the builds use. On Debian or Ubuntu: sudo apt-get install build-essential"
echo "Keep RATTLE_HOME set in new terminals too, and run ./rattlings to start."

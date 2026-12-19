#!/bin/bash
# For maintainers: packs a compiler that you built from source as the files of a release.
#
#     tools/pack-release.sh FOLDER
#
# Run these first, in $RATTLE_HOME/rattle: `./bootstrap.sh` for build/rattle,
# `bootstrap/pack-checked.sh` for build/checked.tar.gz, and `bootstrap/notices.sh` for
# build/notices. This then writes the release's files and its notes to FOLDER, and prints the
# lines that tools/setup.sh needs. .github/workflows/release-toolchain.yml says how to publish.

set -euo pipefail
shopt -s inherit_errexit

[ $# = 1 ] || { echo "usage: tools/pack-release.sh FOLDER" >&2; exit 1; }
: "${RATTLE_HOME:?Set RATTLE_HOME to your checkout of Rattle}"
build=$RATTLE_HOME/rattle/build
for file in rattle checked.tar.gz notices/README.md; do
  [ -e "$build/$file" ] || { echo "pack-release.sh: $build/$file is missing" >&2; exit 1; }
done
[ -z "$(git -C "$RATTLE_HOME" status --porcelain --untracked-files=no)" ] ||
  { echo "pack-release.sh: $RATTLE_HOME has changes, so no commit names what was built" >&2; exit 1; }
commit=$(git -C "$RATTLE_HOME" rev-parse HEAD)

mkdir -p "$1"
cd "$1"
rm -f rattle-x86_64-linux.xz checked.tar.xz checked.tar.xz.part-* notices.tar.gz SHA256SUMS NOTES.md

xz -9 --threads=0 --stdout "$build/rattle" > rattle-x86_64-linux.xz
# xz makes the proof results about 40% smaller than gzip does.
gzip --decompress --stdout "$build/checked.tar.gz" | xz -6 --threads=0 > checked.tar.xz
tar --sort=name --mtime=@0 --owner=0 --group=0 --numeric-owner --create --gzip --file notices.tar.gz \
  --directory "$build" notices
sha256sum rattle-x86_64-linux.xz checked.tar.xz notices.tar.gz > SHA256SUMS
sum_of_rattle=$(sha256sum "$build/rattle" | cut -d ' ' -f 1)

cat > NOTES.md <<EOF
# Unofficial Rattle compiler for x86-64 Linux, built from Rattle's commit ${commit:0:7}

A prebuilt [Rattle](https://github.com/anthropics/rattle) compiler for the exercises of Rattlings, so that you needn't spend hours on building one. \`tools/setup.sh\` fetches these files, checks them and puts them in place, as [the README](https://github.com/fkodom/rattlings#setup) says.

> [!WARNING]
> **This is not an official release of Rattle.** Rattle's authors publish no binaries and had no part in this one. Rattlings' maintainers built it from Rattle's source at commit [\`${commit:0:7}\`](https://github.com/anthropics/rattle/tree/$commit), by the steps of Rattle's own \`bootstrap.sh\`. To trust nothing but that source, [build the compiler yourself](https://github.com/fkodom/rattlings#building-the-compiler-from-source).
>
> Rattle is a research preview. It isn't maintained or security audited, and it shouldn't be used in production or to verify untrusted code.

| File | What it is |
|---|---|
| \`rattle-x86_64-linux.xz\` | The compiler, which is Rattle's \`build/rattle\`: one statically linked executable. No theorem covers it. |
| \`checked.tar.xz\` | The proof results of Rattle's logic and standard library, from \`bootstrap/pack-checked.sh\`. A build with \`--define checked=take\` takes them in place of checking those proofs again, which saves it some minutes and most of its memory: checking them took 8 minutes and 16 GiB on 4 cores. Such a build trusts them: nothing checks them a second time. |
| \`notices.tar.gz\` | The licenses and notices of everything that the two hold, from Rattle's \`bootstrap/notices.sh\`. Rattle itself is under the Apache License 2.0. |
| \`SHA256SUMS\` | The SHA-256 sums of the three. |

All of them fit that one commit of Rattle's source, and no other. Unpacked, the compiler's SHA-256 sum is \`$sum_of_rattle\`.
EOF

# GitHub refuses a push with a file above 100 MB, and a proxy on the way may refuse far less in one
# push. So a large file is cut into parts, which the workflow joins again. Push them a commit at a time.
for file in rattle-x86_64-linux.xz checked.tar.xz; do
  if [ "$(stat --format=%s "$file")" -gt $((32 * 1024 * 1024)) ]; then
    split --bytes=32M "$file" "$file.part-"
    rm "$file"
  fi
done

echo "The release's files are in $1. For tools/setup.sh:"
echo "commit=$commit"
awk '{ name = $2 ~ /^rattle/ ? "compiler" : $2 ~ /^checked/ ? "proofs" : "notices"; print "sum_of_" name "=" $1 }' SHA256SUMS
echo "sum_of_rattle=$sum_of_rattle"

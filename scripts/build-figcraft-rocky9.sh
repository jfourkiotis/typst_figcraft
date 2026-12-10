#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: $0 PATH_TO_FIGCRAFT_SOURCE" >&2
  exit 2
fi

source_dir="$(cd "$1" && pwd)"
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export PATH="$HOME/.cargo/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
if [[ ! -f "$source_dir/Cargo.toml" || ! -f "$source_dir/packaging/linux/package.sh" ]]; then
  echo "not a FigCraft source checkout: $source_dir" >&2
  exit 1
fi
if [[ "$(. /etc/os-release && echo "${ID:-}")" != rocky || "$(. /etc/os-release && echo "${VERSION_ID%%.*}")" != 9 ]]; then
  echo "build must run on Rocky Linux 9 to guarantee its glibc compatibility floor" >&2
  exit 1
fi
if [[ "$(uname -m)" != x86_64 ]]; then
  echo "this package target is x86_64; found $(uname -m)" >&2
  exit 1
fi

dist="$root/dist"
mkdir -p "$dist"
rm -f "$dist"/figcraft-*-linux-x86_64.tar.gz
export DIST="$dist"
export CARGO_TARGET_DIR="${CARGO_TARGET_DIR:-$source_dir/target}"
if [[ ! -d "$source_dir/craft-fonts" ]]; then
  echo "checkout storytold/craft-fonts into $source_dir/craft-fonts before building" >&2
  exit 1
fi
export CRAFT_FONTS_DIR="$source_dir/craft-fonts"
export CRAFT_FONTS_REQUIRED=1
/usr/bin/bash "$source_dir/packaging/linux/package.sh" --formats tar

archive=("$dist"/figcraft-*-linux-x86_64.tar.gz)
if [[ ! -f "${archive[0]}" || "${#archive[@]}" -ne 1 ]]; then
  echo "expected one FigCraft Linux x86_64 tarball in $dist" >&2
  exit 1
fi
tar -tzf "${archive[0]}" | grep -Eq '/(bin/figcraft|usr/bin/figcraft)$'
printf 'Built %s\n' "${archive[0]}"

#!/usr/bin/env bash
set -euo pipefail
out=$(realpath -m "${1:?new output directory}")
shift
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git init -q "$tmp/producer"
revision=f2478feb4b5ae805b635c56e5d15e2e4961cf35a
git -C "$tmp/producer" fetch -q --depth 1 https://github.com/XXTX-TOP/Linux-kernel_deb_builder "$revision"
git -C "$tmp/producer" checkout -q --detach FETCH_HEAD
test "$(git -C "$tmp/producer" rev-parse HEAD)" = "$revision"
python3 "$tmp/producer/openwrt/build.py" "$@" --work "$tmp/build" --output "$out"

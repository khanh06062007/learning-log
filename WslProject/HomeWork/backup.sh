#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
	echo "Cach dung: $0 <thu_muc>" >&2
	exit 1
fi

target="$1"
if [ ! -d "$target" ]; then
	echo "Loi: khong tim thay thu muc $target" >&2
	exit 1
fi

name="backup-$(date +%Y-%m-%d).tar.gz"
tar -czf "$name" "$target"

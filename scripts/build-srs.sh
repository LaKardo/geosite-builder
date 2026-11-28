#!/usr/bin/env bash
# Сборка наборов правил sing-box (.srs) из geosite.db: по одному файлу на категорию.
#   build-srs.sh <geosite.db> <каталог вывода>
# Переменные: SING_BOX — путь к sing-box (по умолчанию из PATH),
#             SRS_VERSION — версия формата набора правил (по умолчанию 2, sing-box >= 1.10).
set -euo pipefail

db=${1:?нужен путь к geosite.db}
out=${2:?нужен каталог вывода}
sb=${SING_BOX:-sing-box}
ver=${SRS_VERSION:-2}

mkdir -p "$out"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# Строки вида "имя (число правил)".
"$sb" geosite list -f "$db" | sed -E 's/[[:space:]]*\([0-9]+\)[[:space:]]*$//' | sort -u > "$tmp/categories"
[ -s "$tmp/categories" ] || { echo "в $db нет категорий" >&2; exit 1; }

count=0
while IFS= read -r cat; do
	[ -n "$cat" ] || continue
	case $cat in
	*/* | *..*) echo "пропущена категория с недопустимым именем: $cat" >&2; continue ;;
	esac
	"$sb" geosite export "$cat" -f "$db" -o "$tmp/src.json" > /dev/null
	jq --argjson v "$ver" '.version = $v' "$tmp/src.json" > "$tmp/geosite-$cat.json"
	"$sb" rule-set compile "$tmp/geosite-$cat.json" -o "$out/geosite-$cat.srs"
	count=$((count + 1))
done < "$tmp/categories"

[ "$count" -gt 0 ] || { echo "не собрано ни одного набора" >&2; exit 1; }
echo "Собрано наборов: $count"

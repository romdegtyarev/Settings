#!/usr/bin/env bash
set -euo pipefail


GITHUB_USER="romdegtyarev"
REPOS_DIR="."
SHOW_ALL=0

usage() {
  echo "Использование: $0 [--all] [ДиректорияСРепозиториями]"
  echo
  echo "  --all  дополнительно вывести полные списки (локальные и starred)"
  echo "  без аргументов сканируется текущая директория"
}

for arg in "$@"; do
  case "$arg" in

    --all)
        SHOW_ALL=1
    ;;

    -h|--help)
        usage;
        exit 0
    ;;

    *)
        REPOS_DIR="$arg"
    ;;
  esac
done

get_local() {
  local d
  for d in "$REPOS_DIR"/*/; do
    if [ -d "$d/.git" ]; then
      git -C "$d" remote -v | awk '/\(fetch\)/ {print $2}'
    fi
  done | sed -E 's#^git@([^:]+):#https://\1/#; s#^ssh://git@([^/]+)/#https://\1/#; s#\.git$##' | sort -u
}

get_stars() {
  local page=1 urls
  while :; do
    urls=$(curl -sf "https://api.github.com/users/$GITHUB_USER/starred?per_page=100&page=$page" | jq -r '.[].html_url')
    [ -z "$urls" ] && break
    echo "$urls"
    page=$((page + 1))
  done | sort -u
}

print_section() {
  echo "===== $1 ====="
  echo "$2"
  echo
}

LOCAL=$(get_local)
STARS=$(get_stars)

if [ -z "$STARS" ]; then
  echo "Ошибка: не удалось получить starred для '$GITHUB_USER'" >&2
  exit 1
fi

if [ "$SHOW_ALL" -eq 1 ]; then
  print_section "Локальные репозитории ($REPOS_DIR)" "$LOCAL"
  print_section "Starred на GitHub ($GITHUB_USER)" "$STARS"
fi

print_section "Есть в stars, но нет локально" "$(comm -13 <(echo "$LOCAL") <(echo "$STARS"))"
print_section "Есть локально, но нет в stars" "$(comm -23 <(echo "$LOCAL") <(echo "$STARS"))"

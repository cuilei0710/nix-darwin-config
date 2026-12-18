#!/bin/bash
set -eu

fail() {
  printf '%s\n' "$1" >&2
  exit 1
}

case "${1:-}" in
  build|switch) action=$1 ;;
  *) fail 'Usage: darwin-task.sh {build|switch}' ;;
esac

if [[ "$action" == switch && ! -t 0 ]]; then
  fail 'Switch requires an interactive terminal.'
fi

script_dir=.
if [[ "$0" == */* ]]; then
  script_dir=${0%/*}
fi
CDPATH= cd -P -- "$script_dir/.."
[[ -f flake.nix ]] || fail "No flake.nix in $PWD."

rebuild=/run/current-system/sw/bin/darwin-rebuild
[[ -x "$rebuild" ]] || fail "Missing executable: $rebuild"
host=$(/usr/sbin/scutil --get LocalHostName) || fail 'Could not determine the local hostname.'
case "$host" in
  Leis-MacBook-Pro|Leis-Mac-mini) ;;
  *) fail "No configuration for this Mac: $host" ;;
esac
flake=".#$host"

if [[ "$action" == build ]]; then
  printf 'Build %s without activating from %s.\n' "$host" "$PWD"
  exec "$rebuild" build --no-update-lock-file --flake "$flake"
fi

printf 'Build and activate %s from %s.\n' "$host" "$PWD"
printf 'Type %s to confirm, or press Enter to cancel: ' "$host"
if ! IFS= read -r confirmation || [[ "$confirmation" != "$host" ]]; then
  printf 'Cancelled. No configuration was activated.\n'
  exit 0
fi

exec /usr/bin/sudo "$rebuild" switch --no-update-lock-file --flake "$flake"

{ pkgs, ... }:

let
  inherit (pkgs.unstable) bun;

  # Zed only checks the Node version; report Bun's Node compatibility level.
  zedNode = pkgs.writeShellScriptBin "zed-node" ''
    if [ "$#" -eq 1 ] && { [ "$1" = -v ] || [ "$1" = --version ]; }; then
      exec ${bun}/bin/bun --no-env-file -e 'console.log("v" + process.versions.node)'
    fi
    exec ${bun}/bin/bun --no-env-file "$@"
  '';

  # Zed's language-server installer uses only: info, install, and config list.
  zedNpm = pkgs.writeShellScriptBin "zed-npm" ''
    set -euo pipefail

    prefix=
    if [ "''${1:-}" = --prefix ]; then
      prefix=$2
      shift 2
    fi

    command=''${1:-}
    [ -n "$command" ] || { echo 'zed-npm: missing command' >&2; exit 2; }
    shift

    packages=()
    while [ "$#" -gt 0 ]; do
      case "$1" in
        --cache=*|--no-package-lock|--save-exact) ;;
        --fetch-retry-mintimeout|--fetch-retry-maxtimeout|--fetch-timeout) shift ;;
        --json) ;;
        -*) echo "zed-npm: unsupported option: $1" >&2; exit 2 ;;
        *) packages+=("$1") ;;
      esac
      shift
    done

    case "$command" in
      info)
        [ "''${#packages[@]}" -eq 1 ] || { echo 'zed-npm: info needs one package' >&2; exit 2; }
        exec ${bun}/bin/bun info --no-env-file --json "''${packages[0]}"
        ;;
      install)
        [ -n "$prefix" ] || { echo 'zed-npm: install needs --prefix' >&2; exit 2; }
        [ "''${#packages[@]}" -gt 0 ] || { echo 'zed-npm: install needs packages' >&2; exit 2; }
        mkdir -p -- "$prefix"
        cd -- "$prefix"
        exec ${bun}/bin/bun add --no-env-file --exact "''${packages[@]}"
        ;;
      config)
        # Zed reads the npm "before" cutoff here; Bun has no equivalent, so report none.
        printf '{}\n'
        ;;
      *)
        echo "zed-npm: unsupported command: $command" >&2
        exit 2
        ;;
    esac
  '';
in
{
  home.packages = [
    zedNode
    zedNpm
  ];
}

# shellcheck shell=bash
repo_root=$(cd "$(dirname "$0")/.." && pwd)
isolated_home=$(mktemp -d)
trap 'rm -rf "${isolated_home:?}"' EXIT

unset XDG_CONFIG_HOME XDG_DATA_HOME XDG_STATE_HOME XDG_CACHE_HOME
ln -s "$repo_root" "$isolated_home/dotfiles"

make_in_isolated_home() {
    make -s -C "$repo_root" HOME="$isolated_home" "$@"
}

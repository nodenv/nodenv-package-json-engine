# nodenv-version-name has already applied `nodenv shell` (NODENV_VERSION) and
# .node-version (NODENV_VERSION_FILE). package.json only overrides the global version.
[ "${NODENV_VERSION_FILE-}" = "$NODENV_ROOT/version" ] || return 0

# Writes the full path to the root of this plugin to standard out,
# even when this hook is symlinked (e.g. Homebrew's etc/nodenv.d).
#
# Adapted from:
# http://www.ostricher.com/2014/10/the-right-way-to-get-the-directory-of-a-bash-script/
# http://stackoverflow.com/a/12694189/407845
plugin_root() {
  local src="${BASH_SOURCE[0]}" dir

  # while $src is a symlink, resolve it
  while [ -h "$src" ]; do
    dir="${src%/*}"
    src="$(readlink "$src")"

    # If $src was a relative symlink (so no "/" as prefix),
    # need to resolve it relative to the symlink base directory
    [[ $src != /* ]] && src="$dir/$src"
  done
  dir="${src%/*}"

  echo "$dir/../../.."
}

# nodenv-package-json exits 2 when no installed version satisfies the range
if NODENV_PACKAGE_JSON_VERSION=$("$(plugin_root)/libexec/nodenv-package-json" 2>&1); then
  # shellcheck disable=2034
  NODENV_VERSION=$NODENV_PACKAGE_JSON_VERSION
elif [ $? -eq 2 ]; then
  echo "$NODENV_PACKAGE_JSON_VERSION" >&2
  exit 1
fi
unset -f plugin_root
unset NODENV_PACKAGE_JSON_VERSION

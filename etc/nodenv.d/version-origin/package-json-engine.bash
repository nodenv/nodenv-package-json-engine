# package.json yields to `nodenv shell` and .node-version
if [ -n "$(nodenv-sh-shell 2>/dev/null)" ] || [ -n "$(nodenv-local 2>/dev/null)" ]; then
  return 0
fi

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

if NODENV_PACKAGE_JSON_FILE=$("$(plugin_root)/libexec/nodenv-package-json-engine-file") &&
  "$(plugin_root)/libexec/nodenv-package-json-engine-file-read" "$NODENV_PACKAGE_JSON_FILE" >/dev/null; then
  # shellcheck disable=2034
  NODENV_VERSION_ORIGIN="$NODENV_PACKAGE_JSON_FILE#engines.node"
fi
unset -f plugin_root
unset NODENV_PACKAGE_JSON_FILE

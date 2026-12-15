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

# package.json yields to .node-version and `nodenv shell`, but not `nodenv global`
if [ -z "$(nodenv local 2>/dev/null)" ] && [ -z "$(nodenv sh-shell 2>/dev/null)" ]; then
  # nodenv-package-json exits 2 when no installed version satisfies the range
  if NODENV_PACKAGE_JSON_VERSION=$("$(plugin_root)/libexec/nodenv-package-json" 2>&1); then
    # shellcheck disable=2034
    NODENV_VERSION=$NODENV_PACKAGE_JSON_VERSION
  elif [ $? -eq 2 ]; then
    echo "$NODENV_PACKAGE_JSON_VERSION" >&2
    exit 1
  fi
fi
unset -f plugin_root
unset NODENV_PACKAGE_JSON_VERSION

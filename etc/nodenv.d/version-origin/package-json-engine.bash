# Find the root of this plugin, even when this hook is symlinked (e.g. Homebrew's etc/nodenv.d).
# Adapted from:
# http://www.ostricher.com/2014/10/the-right-way-to-get-the-directory-of-a-bash-script/
# http://stackoverflow.com/a/12694189/407845
src="${BASH_SOURCE[0]}"

# while $src is a symlink, resolve it
while [ -h "$src" ]; do
  dir="${src%/*}"
  src="$(readlink "$src")"

  # If $src was a relative symlink (so no "/" as prefix),
  # need to resolve it relative to the symlink base directory
  [[ $src != /* ]] && src="$dir/$src"
done
plugin_root="${src%/*}/../../.."

# shellcheck source=libexec/nodenv-package-json-engine
source "$plugin_root/libexec/nodenv-package-json-engine"
unset src dir plugin_root

ENGINES_EXPRESSION=$(get_expression_respecting_precedence)
if [ -n "$ENGINES_EXPRESSION" ]; then
  # shellcheck disable=2034
  NODENV_VERSION_ORIGIN="$(package_json_path)#engines.node"
fi
unset ENGINES_EXPRESSION

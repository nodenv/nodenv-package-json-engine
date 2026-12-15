# Follow symlinks (e.g. Homebrew's etc/nodenv.d) back to the plugin
package_json_engine_hook=${BASH_SOURCE[0]}
while [ -L "$package_json_engine_hook" ]; do
  package_json_engine_link=$(readlink "$package_json_engine_hook")
  [[ $package_json_engine_link == /* ]] ||
    package_json_engine_link=${package_json_engine_hook%/*}/$package_json_engine_link
  package_json_engine_hook=$package_json_engine_link
done
# shellcheck source=libexec/nodenv-package-json-engine
source "${package_json_engine_hook%/*}/../../../libexec/nodenv-package-json-engine"
unset package_json_engine_hook package_json_engine_link

ENGINES_EXPRESSION=$(get_expression_respecting_precedence)
if [ -n "$ENGINES_EXPRESSION" ]; then
  # shellcheck disable=2034
  NODENV_VERSION_ORIGIN="$(package_json_path)#engines.node"
fi
unset ENGINES_EXPRESSION

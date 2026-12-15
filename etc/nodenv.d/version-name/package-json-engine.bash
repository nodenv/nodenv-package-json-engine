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

if ! NODENV_PACKAGE_JSON_VERSION=$(get_version_respecting_precedence); then
  echo "package-json-engine: version satisfying \`$(get_expression_respecting_precedence)' is not installed" >&2
  exit 1
elif [ -n "$NODENV_PACKAGE_JSON_VERSION" ]; then
  # shellcheck disable=2034
  NODENV_VERSION="${NODENV_PACKAGE_JSON_VERSION}"
fi
unset NODENV_PACKAGE_JSON_VERSION

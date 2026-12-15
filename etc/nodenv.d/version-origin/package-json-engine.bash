# package.json yields to `nodenv shell` and .node-version
if [ -n "$(nodenv-sh-shell 2>/dev/null)" ] || [ -n "$(nodenv-local 2>/dev/null)" ]; then
  return 0
fi

if NODENV_PACKAGE_JSON_FILE=$(nodenv-package-json-engine --file 2>/dev/null); then
  # shellcheck disable=2034
  NODENV_VERSION_ORIGIN="$NODENV_PACKAGE_JSON_FILE#engines.node"
fi
unset NODENV_PACKAGE_JSON_FILE

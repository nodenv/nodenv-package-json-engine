# package.json yields to `nodenv shell` and .node-version
if [ -n "$(nodenv-sh-shell 2>/dev/null)" ] || [ -n "$(nodenv-local 2>/dev/null)" ]; then
  return 0
fi

# nodenv-package-json-engine exits 2 when no installed version satisfies the range
if NODENV_PACKAGE_JSON_VERSION=$(nodenv-package-json-engine 2>&1); then
  # shellcheck disable=2034
  NODENV_VERSION=$NODENV_PACKAGE_JSON_VERSION
elif [ $? -eq 2 ]; then
  echo "$NODENV_PACKAGE_JSON_VERSION" >&2
  exit 1
fi
unset NODENV_PACKAGE_JSON_VERSION

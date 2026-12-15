# shellcheck shell=bash

load '../node_modules/bats-support/load'
load '../node_modules/bats-assert/load'

setup() {
  # common nodenv setup

  # unset all NODENV_ vars (e.g. NODENV_HOOK_PATH when run via an npm shim)
  local nodenv_var
  for nodenv_var in $(env 2>/dev/null | grep '^NODENV_' | cut -d= -f1); do
    unset "$nodenv_var"
  done

  local node_modules_bin=$BATS_TEST_DIRNAME/../node_modules/.bin

  export PATH="$node_modules_bin:/usr/bin:/bin:/usr/sbin:/sbin"

  export NODENV_ROOT="$BATS_TEST_DIRNAME/fixtures/nodenv_root"

  # custom setup
  EXAMPLE_PACKAGE_DIR="$BATS_TMPDIR/example_package"
  mkdir -p "$EXAMPLE_PACKAGE_DIR"
  cd "$EXAMPLE_PACKAGE_DIR" || return 1
}

teardown() {
  rm -f "$EXAMPLE_PACKAGE_DIR"/.node-version
  rm -rf "$EXAMPLE_PACKAGE_DIR"/package.json
  rm -f "$NODENV_ROOT/version"
}

in_example_package() {
  cd "$EXAMPLE_PACKAGE_DIR" || return 1
}

in_package_for_engine() {
  in_example_package
  cat <<JSON >package.json
{
  "engines": {
    "node": "$1"
  }
}
JSON
}

in_package_with_babel_env() {
  in_example_package
  cat <<JSON >package.json
{
  "presets": [
    ["env", {
      "targets": {
        "node": "current"
      }
    }]
  ]
}
JSON
}

#!/usr/bin/env bats

load test_helper

package_json_engine_file() {
  "$BATS_TEST_DIRNAME/../libexec/nodenv-package-json-engine-file" "$@"
}

@test 'Finds package.json in the current directory' {
  in_package_for_engine 4.2.1

  run package_json_engine_file
  assert_success
  assert_output "$PWD/package.json"
}

@test 'Finds package.json in a parent directory' {
  in_package_for_engine 4.2.1
  mkdir -p sub/dir && cd sub/dir || return 1

  run package_json_engine_file
  assert_success
  assert_output "$EXAMPLE_PACKAGE_DIR/package.json"
}

@test 'Finds package.json from a given directory' {
  in_package_for_engine 4.2.1
  cd "$BATS_TEST_TMPDIR" || return 1

  run package_json_engine_file "$EXAMPLE_PACKAGE_DIR"
  assert_success
  assert_output "$EXAMPLE_PACKAGE_DIR/package.json"
}

@test 'Prefers NODENV_DIR over PWD' {
  in_package_for_engine 4.2.1
  cd "$BATS_TEST_TMPDIR" || return 1
  echo '{}' >package.json

  NODENV_DIR=$EXAMPLE_PACKAGE_DIR run package_json_engine_file
  assert_success
  assert_output "$EXAMPLE_PACKAGE_DIR/package.json"
}

@test 'Fails without package.json' {
  cd "$BATS_TEST_TMPDIR" || return 1

  run package_json_engine_file
  assert_failure
  assert_output ''
}

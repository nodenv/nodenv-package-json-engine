#!/usr/bin/env bats

load test_helper

package_json_engine_file_read() {
  "$BATS_TEST_DIRNAME/../libexec/nodenv-package-json-engine-file-read" "$@"
}

@test 'Prints the engines.node range' {
  in_package_for_engine '>= 4.0.0'

  run package_json_engine_file_read package.json
  assert_success
  assert_output '>= 4.0.0'
}

@test 'Fails without engines.node' {
  in_package_with_babel_env

  run package_json_engine_file_read package.json
  assert_failure
  assert_output ''
}

@test 'Fails with empty engines.node' {
  in_package_for_engine ''

  run package_json_engine_file_read package.json
  assert_failure
  assert_output ''
}

@test 'Fails with malformed package.json' {
  in_example_package
  echo '{ "engines": ' >package.json

  run package_json_engine_file_read package.json
  assert_failure
  assert_output ''
}

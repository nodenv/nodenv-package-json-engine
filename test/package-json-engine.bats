#!/usr/bin/env bats

load test_helper

@test 'Prints the greatest installed version satisfying engines.node' {
  in_package_for_engine '^4.0.0'

  run nodenv package-json-engine
  assert_success
  assert_output '4.2.1'
}

@test 'Ignores .node-version' {
  in_package_for_engine 4.2.1
  nodenv local 5.0.0

  run nodenv package-json-engine
  assert_success
  assert_output '4.2.1'
}

@test 'Fails without package.json' {
  in_example_package

  run nodenv package-json-engine
  assert_failure 1
  assert_output 'package-json-engine: no package.json found for this directory'
}

@test 'Fails without engines.node' {
  in_package_with_babel_env

  run nodenv package-json-engine
  assert_failure 1
  assert_output "package-json-engine: no engines.node range in \`$PWD/package.json'"
}

@test 'Fails with status 2 when no installed version satisfies the range' {
  in_package_for_engine '^1.0.0'

  run nodenv package-json-engine
  assert_failure 2
  assert_output "package-json-engine: version satisfying \`^1.0.0' is not installed"
}

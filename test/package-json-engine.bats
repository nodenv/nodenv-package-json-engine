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

@test 'Is completed as a nodenv command' {
  run nodenv completions --complete
  assert_success
  assert_line 'package-json-engine'
  refute_line 'package-json-engine-file'
  refute_line 'package-json-engine-file-read'
}

@test 'Completes only --help' {
  run nodenv completions package-json-engine
  assert_success
  assert_output '--help'
}

@test 'Prints help' {
  run nodenv package-json-engine --help
  assert_success
  assert_line 'Usage: nodenv package-json-engine'
}

@test '--file prints the package.json path' {
  in_package_for_engine 4.2.1

  run nodenv package-json-engine --file
  assert_success
  assert_output "$PWD/package.json"
}

@test '--file prints the path even when no installed version satisfies the range' {
  in_package_for_engine '^1.0.0'

  run nodenv package-json-engine --file
  assert_success
  assert_output "$PWD/package.json"
}

@test '--file fails without engines.node' {
  in_package_with_babel_env

  run nodenv package-json-engine --file
  assert_failure 1
}

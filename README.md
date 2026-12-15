# nodenv-package-json-engine

A [nodenv][] plugin to activate Node version from the `package.json#engines.node` field.

[![Tests](https://img.shields.io/github/actions/workflow/status/nodenv/nodenv-package-json-engine/test.yml?label=tests&logo=github)](https://github.com/nodenv/nodenv-package-json-engine/actions/workflows/test.yml)
[![Latest GitHub Release](https://img.shields.io/github/v/release/nodenv/nodenv-package-json-engine?label=github&logo=github&sort=semver)](https://github.com/nodenv/nodenv-package-json-engine/releases/latest)
[![Latest Homebrew Release](<https://img.shields.io/badge/dynamic/regex?label=homebrew-nodenv&logo=homebrew&logoColor=white&url=https%3A%2F%2Fraw.githubusercontent.com%2Fnodenv%2Fhomebrew-nodenv%2Frefs%2Fheads%2Fmain%2FFormula%2Fnodenv-package-json-engine.rb&search=archive%2Frefs%2Ftags%2Fv(%3F%3Cversion%3E%5Cd%2B.*).tar.gz&replace=v%24%3Cversion%3E>)](https://github.com/nodenv/homebrew-nodenv/blob/main/Formula/nodenv-package-json-engine.rb)
[![Latest npm Release](https://img.shields.io/npm/v/@nodenv/nodenv-package-json-engine?logo=npm&logoColor=white)](https://www.npmjs.com/package/@nodenv/nodenv-package-json-engine/v/latest)

This is a plugin for [nodenv][] that detects
the Node.js version based on the
[`engines`](https://docs.npmjs.com/files/package.json#engines) field of the
current tree's `package.json` file. The `$NODENV_VERSION` environment variable
(set with `nodenv shell`) and `.node-version` files still take precedence.

When `engines` is configured with a range this plugin chooses the greatest
installed version matching the range, or exits with an error if none match.

<!-- toc -->

- [Installation](#installation)
  - [Installing with Git](#installing-with-git)
  - [Installing with Homebrew](#installing-with-homebrew)
- [Usage](#usage)
- [Contributing](#contributing)
- [Credits](#credits)

<!-- tocstop -->

## Installation

### Installing with Git

```console
git clone https://github.com/nodenv/nodenv-package-json-engine.git $(nodenv root)/plugins/nodenv-package-json-engine
```

### Installing with Homebrew

MacOS users can install [many nodenv
plugins](https://github.com/nodenv/homebrew-nodenv) with
[Homebrew](http://brew.sh).

_This is the recommended method of installation if you installed nodenv with
Homebrew._

```console
brew tap nodenv/nodenv
brew install nodenv-package-json-engine
```

## Usage

To verify the plugin is installed and working, run `nodenv package-json-engine`
from anywhere in a project whose `package.json` has `engines.node`. It prints
the greatest installed Node version satisfying that range:

```console
$ nodenv package-json-engine
24.24.0
```

If it can't select a version, it says why instead:

```console
$ nodenv package-json-engine
nodenv: package-json-engine: version satisfying `^26' is not installed
```

If the plugin isn't installed, nodenv reports
``nodenv: no such command `package-json-engine'`` instead.

`nodenv package-json-engine` reports what `package.json` selects even when
a `.node-version` file or `nodenv shell` takes precedence. To see which
version is actually in effect, and what set it, run `nodenv version`:

```console
$ nodenv version
24.24.0 (set by /path/to/project/package.json#engines.node)
```

## Contributing

`npm install` and `npm test` from within the project.

## Credits

`package.json` inspection and SemVer integration heavily inspired by nvmish
[[1]](https://github.com/goodeggs/homebrew-delivery-eng/blob/master/nvmish.sh)
[[2]](https://gist.github.com/assaf/ee377a186371e2e269a7) and
[rbenv-bundler-ruby-version](https://github.com/aripollak/rbenv-bundler-ruby-version).

Shell SemVer range support provided by [sh-semver](https://github.com/qzb/sh-semver).

`package.json` parsing provided by [JSON.sh](https://github.com/dominictarr/JSON.sh).

[nodenv]: https://github.com/nodenv/nodenv

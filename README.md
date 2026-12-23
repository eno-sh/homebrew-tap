# Eno.js for Homebrew

Install [Eno.js](https://github.com/eno-sh/enojs) from the project's Homebrew tap. Version 0.1.0 is an early alpha.

## Quick start

```sh
brew install eno-sh/tap/eno
eno --version
```

The default formula selects Go on Linux and Intel Macs, and Epic on Apple Silicon. Linux needs a recent glibc. On Apple Silicon, run Homebrew in a native ARM64 shell.

## Choose an edition

| Formula | Linux x64 / ARM64 | Intel Mac | Apple Silicon | Command |
| --- | --- | --- | --- | --- |
| [eno](Formula/eno.rb) | Go | Go | Epic | `eno` |
| [eno-core-ai](Formula/eno-core-ai.rb) | Core AI | Core AI | Core AI | `eno-core-ai` |
| [eno-core-container](Formula/eno-core-container.rb) | Core Container | Core Container | No matching build | `eno-core-container` |
| [eno-wasm](Formula/eno-wasm.rb) | Wasm | Wasm | Wasm | `eno-wasm` |

The optional editions install separate commands and can coexist. The Linux Core AI formula uses GCC for its OpenMP runtime. Choose the ones you need.

```sh
brew install eno-sh/tap/eno-core-ai
brew install eno-sh/tap/eno-core-container
brew install eno-sh/tap/eno-wasm
```

The standalone Wasm edition has no JavaScript engine. Package availability describes the release binaries. Individual experimental features may have additional platform requirements.

## Trust and maintenance

If Homebrew asks for trust, review the linked formula first. To limit trust to the default formula, run `brew trust --formula eno-sh/tap/eno`, then repeat the install command. Substitute the matching formula name for other editions.

Run `brew update` and `brew upgrade eno-sh/tap/eno` to upgrade. Run `brew uninstall eno-sh/tap/eno` to remove it.

The formulas fetch prebuilt archives from [Eno.js releases](https://github.com/eno-sh/enojs/releases) and pin their SHA-256 checksums. Update versions, URLs and hashes together. Check the available architectures against the actual assets and test each formula on its supported platforms with `brew test eno-sh/tap/<formula>`.

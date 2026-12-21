# Slate Homebrew tap

Install the macOS terminal Markdown editor on macOS 15 or newer:

```sh
brew install MrVersano/tap/slate
```

Update:

```sh
brew update && brew upgrade slate
```

Verify the installed version with `slate --version`. Uninstall with `brew uninstall slate`; notes and settings remain on disk.

Prebuilt bottles support Apple silicon and Intel. To build from the versioned, dependency-locked source archive instead, run `brew install --build-from-source MrVersano/tap/slate`.

If `~/.local/bin/slate` already exists, move it aside before switching to Homebrew so it does not shadow the packaged executable. See the [migration instructions](https://github.com/MrVersano/slate_cli#switch-from-a-manual-installation).

Formula updates are published by the [Slate release workflow](https://github.com/MrVersano/slate_cli/actions/workflows/release.yml). The source repository holds the formula template and packaging tests. Tap CI verifies installation and terminal editing on Apple silicon and Intel.

Slate and this tap are MIT licensed. This is an independently maintained third-party tap.

# Homebrew tap

```sh
brew install filwiesner/tap/mop
```

This installs [mop](https://github.com/filwiesner/mop), which checks Kotlin and Swift code against your team's guidelines.
It needs a Mac with Apple silicon and macOS 15 or newer, or Linux on an x86-64 processor with AVX2.

## After a release of mop

```sh
./update.sh
git commit -am "mop VERSION" && git push
```

The script takes the version and the checksums from mop's latest release.

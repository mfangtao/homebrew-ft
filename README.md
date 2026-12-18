# homebrew-ft

[Homebrew](https://brew.sh) tap for the [FT language](https://github.com/mfangtao/ft-lang).

## Install

```bash
brew tap mfangtao/ft
brew install ft-lang
ft --help
```

Formula depends on `python@3.12`.

## Upgrade

```bash
brew update
brew upgrade ft-lang
```

## Release automation

This tap is bumped automatically when a new [ft-lang release](https://github.com/mfangtao/ft-lang/releases) is published: the **Bump taps** workflow in [`mfangtao/ft-lang`](https://github.com/mfangtao/ft-lang) (`.github/workflows/bump-taps.yml`) runs `scripts/bump_taps.py`, which rewrites `Formula/ft-lang.rb` (url, version, sha256) and commits here.

That workflow needs the `TAP_TOKEN` secret — a PAT with `contents: write` on this repo. The default `GITHUB_TOKEN` only covers `ft-lang` and **cannot** push cross-repo, so without `TAP_TOKEN` the workflow warns and skips. See `.github/workflows/bump-taps.yml` in ft-lang for setup steps.

To bump manually instead (from a ft-lang checkout):

```bash
python scripts/bump_taps.py v1.4.1 --brew-dir ../homebrew-ft
git -C ../homebrew-ft push
```

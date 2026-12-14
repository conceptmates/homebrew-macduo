# conceptmates/homebrew-macduo

Homebrew casks for [Mac Duo](https://github.com/conceptmates/mac-duo).

```sh
brew tap conceptmates/macduo
brew trust conceptmates/macduo                 # newer Homebrew asks you to trust taps outside its own
brew install --cask mac-duo                    # viewer (the Mac you sit at)
brew install --cask mac-duo-host               # host (the Mac being controlled)
```

The casks are updated by `tools/release.sh` in the mac-duo repo.

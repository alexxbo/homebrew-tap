# Homebrew tap for SDK Manager for Android

```sh
brew install --cask alexxbo/tap/sdk-manager-for-android
```

The cask installs the DMG from the [GitHub release](https://github.com/alexxbo/sdk-manager-for-android/releases)
and the Android CLI it drives. The app is ad-hoc signed and not notarized, so macOS asks you to allow it once:
see the [app's README](https://github.com/alexxbo/sdk-manager-for-android#install).

The release workflow of the app updates `version` and `sha256` in `Casks/sdk-manager-for-android.rb` after each release.

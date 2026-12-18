cask "sdk-manager-for-android" do
  version "0.0.0-trial.1"
  sha256 "d0769e721f77c78e69ce8d5dbb3bff98eefcc2413c6e0ee2124f14cf30077a62"

  url "https://github.com/alexxbo/sdk-manager-for-android/releases/download/v#{version}/SDK-Manager-for-Android-#{version}.dmg"
  name "SDK Manager for Android"
  desc "Manage the Android SDK and emulators without an IDE"
  homepage "https://github.com/alexxbo/sdk-manager-for-android"

  depends_on cask: "android-cli"
  depends_on macos: :sonoma

  app "SDK Manager for Android.app"

  zap trash: [
    "~/Library/Application Support/AndroidManager",
    "~/Library/Caches/io.github.alexxbo.sdk-manager-for-android",
    "~/Library/Preferences/io.github.alexxbo.sdk-manager-for-android.plist",
    "~/Library/Saved Application State/io.github.alexxbo.sdk-manager-for-android.savedState",
  ]
end

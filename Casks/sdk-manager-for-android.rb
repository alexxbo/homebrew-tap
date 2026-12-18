cask "sdk-manager-for-android" do
  version "1.0.0-alpha.1"
  sha256 "f4f93ec19c1fcd6d974fbd673103f167806b5a6bfdd104b2d2a55a6edf5f2111"

  url "https://github.com/alexxbo/sdk-manager-for-android/releases/download/v#{version}/SDK-Manager-for-Android-#{version}.dmg"
  name "SDK Manager for Android"
  desc "Manage the Android SDK and emulators without an IDE"
  homepage "https://github.com/alexxbo/sdk-manager-for-android"

  depends_on cask: "android-cli"
  depends_on macos: ">= :sonoma"

  app "SDK Manager for Android.app"

  zap trash: [
    "~/Library/Application Support/AndroidManager",
    "~/Library/Caches/io.github.alexxbo.sdk-manager-for-android",
    "~/Library/Preferences/io.github.alexxbo.sdk-manager-for-android.plist",
    "~/Library/Saved Application State/io.github.alexxbo.sdk-manager-for-android.savedState",
  ]
end

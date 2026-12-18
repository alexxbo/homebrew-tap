cask "sdk-manager-for-android" do
  version "1.0.0-alpha.2"
  sha256 "3295447308360dd5e71e626f7e56ca8a363634d795e28aa75c29d2032804eb9c"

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

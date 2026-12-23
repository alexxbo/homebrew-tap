cask "sdk-manager-for-android" do
  version "1.2.0"
  sha256 "c4abf3bcf904fb720b4c5e1508edb5e436f32002a0bc2379c55fefe55d530f87"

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

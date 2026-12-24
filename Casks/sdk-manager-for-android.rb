cask "sdk-manager-for-android" do
  version "1.3.0"
  sha256 "2f70ba9c889e0ee153169925cfe4f54d42d191b174d36184fe2f8de7d3cae8d4"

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

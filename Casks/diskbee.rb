cask "diskbee" do
  version "4.6.8"
  sha256 "b720551087a9452cf60d60929af790b0af5ca1b0993573e4c8251737362cf346"

  url "https://www.ntfs.pro/download/DiskBee-#{version}.dmg"
  name "DiskBee"
  desc "Reads and writes NTFS drives"
  homepage "https://www.ntfs.pro/"

  livecheck do
    url "https://www.ntfs.pro/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "DiskBee.app"

  zap trash: [
    "~/Library/Application Support/com.ntfsprokit.app",
    "~/Library/Application Support/NTFSProKit",
    "~/Library/Caches/com.ntfsprokit.app",
    "~/Library/Preferences/com.ntfsprokit.app.plist",
  ]
end

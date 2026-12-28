cask "diskbee" do
  version "4.6.7"
  sha256 "c7c97fe72d60c3b9662f3221bfde811f516751a451509c7079ef55f06d30859d"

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

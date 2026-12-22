cask "wikidrive" do
  version "1.2.18"
  sha256 "9e0ff61367bb2c0cab8e1c71ed68a4b2a9c6535054eb97a849bce28e87408b29"

  url "https://wikidrive.app/download/files/WikiDrive_1.2.18_universal.dmg",
      verified: "wikidrive.app/download/files/"
  name "WikiDrive"
  desc "AI team chatroom & cloud workspace connecting ChatGPT, Claude, Cursor, and Gemini"
  homepage "https://wikidrive.app/"

  livecheck do
    url "https://wikidrive.app/api/releases/catalog"
    strategy :json do |json|
      json.dig("desktop", "version")
    end
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "WikiDrive.app"

  zap trash: [
    "~/Library/Application Support/app.wikidrive.desktop",
    "~/Library/Caches/app.wikidrive.desktop",
    "~/Library/Logs/app.wikidrive.desktop",
    "~/Library/Preferences/app.wikidrive.desktop.plist",
    "~/Library/Saved Application State/app.wikidrive.desktop.savedState",
  ]
end

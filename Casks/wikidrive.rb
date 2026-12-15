cask "wikidrive" do
  version "1.0.8"
  sha256 "62e03125f2f89f819a7502926808a78483322b129da49fedc2bd2190a7901dbe"

  url "https://wikidrive.app/download/files/WikiDrive_1.0.8_universal.dmg",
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

cask "wikidrive" do
  version "1.1.0"
  sha256 "3ca1ae68a35dbcde669a6624c1a062089d81b2ae60d2dd467526d4a9cc23299c"

  url "https://wikidrive.app/download/files/WikiDrive_1.1.0_universal.dmg",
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

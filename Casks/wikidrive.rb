cask "wikidrive" do
  version "1.0.12"
  sha256 "410ddc02433a0e6ff08fd69f0761adfca5b341c5a841623e730d6fa967bdc3eb"

  url "https://wikidrive.app/download/files/WikiDrive_1.0.12_universal.dmg",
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

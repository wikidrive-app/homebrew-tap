cask "wikidrive" do
  version "1.2.41"
  sha256 "0532c8d87f6bf901ab2b0b0308adc95cc02465e2709c7ce1d27ba9a753649456"

  url "https://wikidrive.app/download/files/WikiDrive_1.2.41_universal.dmg"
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
  depends_on macos: :big_sur

  app "WikiDrive.app"

  zap trash: [
    "~/Library/Application Support/app.wikidrive.desktop",
    "~/Library/Caches/app.wikidrive.desktop",
    "~/Library/Logs/app.wikidrive.desktop",
    "~/Library/Preferences/app.wikidrive.desktop.plist",
    "~/Library/Saved Application State/app.wikidrive.desktop.savedState",
  ]
end

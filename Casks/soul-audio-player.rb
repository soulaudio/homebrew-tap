cask "soul-audio-player" do
  version "0.1.0"
  sha256 "c4b81bcef12b14e5e9937d8c2e5c69cc146e727484bab82b1188d72306c174a2"

  url "https://github.com/soulaudio/player/releases/download/v#{version}/Soul-Audio-Player_#{version}_universal.dmg"
  name "Soul Audio Player"
  desc "Gapless, bit-perfect music player for local and remote libraries"
  homepage "https://github.com/soulaudio/player"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Soul Audio Player.app"

  uninstall quit: "co.soulaudio.player"

  zap trash: [
    "~/Library/Application Support/soul-audio-player",
    "~/Library/Caches/co.soulaudio.player",
    "~/Library/Caches/soul-audio-player",
    "~/Library/HTTPStorages/co.soulaudio.player",
    "~/Library/Logs/Soul Audio Player",
    "~/Library/Preferences/co.soulaudio.player.plist",
    "~/Library/Saved Application State/co.soulaudio.player.savedState",
  ]

  caveats <<~EOS
    Soul Audio Player is not notarized by Apple yet. If macOS blocks the first launch,
    open System Settings -> Privacy & Security and click "Open Anyway".
    Soul Audio Player updates itself; `brew upgrade` leaves it alone.
  EOS
end

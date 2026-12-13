cask "basil" do
  version "1.1.2"
  sha256 "1a641c094e514eb35c3c6290d64ae34bb7477ecef5ef8683c6b81875137a9410"

  url "https://github.com/stratten/Basil_OS/releases/download/v#{version}/Basil.dmg"
  name "Basil"
  desc "Local-first AI assistant with agents, transcription, and meeting notes"
  homepage "https://basil.ac/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Basil.app"

  zap trash: "~/Library/Application Support/Basil"
end

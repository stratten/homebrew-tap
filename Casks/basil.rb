cask "basil" do
  version "1.0.4"
  sha256 "59b8f480891fae083a1f1ddade8f290ea8b6b690e5cf9fc5d75933594e3d0b87"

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

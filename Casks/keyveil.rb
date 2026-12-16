cask "keyveil" do
  version "0.1.0"
  sha256 "f1d8f93656db03362913d5cd8ff31a6e3a65df23cc3e4b6380e2c74afa816c39"

  url "https://github.com/echaouchna/keyveil-releases/releases/download/v#{version}/Keyveil_#{version}_universal.dmg"
  name "Keyveil"
  desc "Keep real API keys in the Keychain and give local apps stand-in keys"
  homepage "https://echaouchna.github.io/keyveil-desktop/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Keyveil.app"
  # The same program answers `keyveil run` and `keyveil read` when started under that name.
  binary "#{appdir}/Keyveil.app/Contents/MacOS/keyveil-desktop", target: "keyveil"

  uninstall quit: "dev.keyveil.desktop"

  zap trash: [
    "~/Library/Application Support/dev.keyveil.desktop",
    "~/Library/Caches/dev.keyveil.desktop",
    "~/Library/WebKit/dev.keyveil.desktop",
  ]

  caveats <<~TEXT
    Before uninstalling, open Keyveil > Settings and remove its lines from your shell
    startup files. Your keys stay in the login Keychain under "dev.keyveil.desktop" until
    you delete them in Keychain Access.
  TEXT
end

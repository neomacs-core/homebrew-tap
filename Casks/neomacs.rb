cask "neomacs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.0.21"
  sha256 arm:   "a28b4d22c11418f10b23c2642142a702891e1a1953e9f26a4c569a5db0b85486",
         intel: "330e561d44ed79af569c89c69ec8034d78839cad25211d0f9745e996bf33acd7"

  url "https://github.com/eval-exec/neomacs/releases/download/v#{version}/neomacs-#{version}-#{arch}-apple-darwin.dmg"
  name "Neomacs"
  desc "Emacs-compatible text editor with a GPU-accelerated renderer"
  homepage "https://github.com/eval-exec/neomacs"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "neomacs.app"
  binary "#{appdir}/neomacs.app/Contents/MacOS/neomacs"
  binary "#{appdir}/neomacs.app/Contents/MacOS/neomacsclient"

  zap trash: [
    "~/Library/Preferences/org.neomacs.plist",
    "~/Library/Saved Application State/org.neomacs.savedState",
  ]
end

cask "neomacs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.0.22"
  sha256 arm:   "21649be9cb527439c5421d93613f063171370c624ecb50ecf62259f1245f5243",
         intel: "aa03386caf6cd12275c6c91342e28ebb74cda8f8901a139eac16467756a77d54"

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

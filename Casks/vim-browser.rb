cask "vim-browser" do
  version "0.1.1"
  sha256 "50819fab3eefb2beddef7743342387e76d1d5dab2f4ccb64727d79c701eb32cb"

  url "https://github.com/juninhopo/vim-browser/releases/download/v#{version}/VimBrowser-macos-arm64.tar.gz"
  name "VimBrowser"
  desc "Native macOS web browser built from the ground up around Vim mode"
  homepage "https://vimbrowser.com"

  app "VimBrowser.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/VimBrowser.app"],
                   sudo: false
  end

  zap trash: [
    "~/.config/vim-browser",
    "/tmp/vim-browser.log",
  ]
end

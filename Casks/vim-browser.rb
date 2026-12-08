cask "vim-browser" do
  version "0.2.12"
  sha256 "00aab002c1ad6e4fac8046f744bbfd7e1e41e1d2aeeb2f2ad48d119ad1463c05"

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

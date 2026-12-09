cask "vim-browser" do
  version "0.2.15"
  sha256 "48a3c5e0b17fc512308c39b978bf8aa8d926e8668e3dfd0f5e848e775eaa239e"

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

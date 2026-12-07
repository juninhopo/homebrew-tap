cask "vim-browser" do
  version "0.1.7"
  sha256 "4b23b8e165f8894e0ccc6f7fba142895c43b61451f76c04049c0b3abc5c75054"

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

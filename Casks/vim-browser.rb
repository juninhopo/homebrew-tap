cask "vim-browser" do
  version "0.2.13"
  sha256 "a8e759df6639e383c025cd47bcf802a65aa5ceb33e556b4ce56f50703dd6005d"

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

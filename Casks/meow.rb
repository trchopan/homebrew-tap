cask "meow" do
  arch arm: "aarch64-apple-darwin", intel: "x86_64-apple-darwin"

  version "0.2.0"
  sha256 arm:   "e2fb0612d988e73b26dc719bf53f4b8bcbd2c088cc9ac2a693d5f674fed6284f",
         intel: "ec277034b227c84fb9994e7e67c5e862cd7b008eb99f2176cd503e7b9ab66c61"

  url "https://github.com/trchopan/meow/releases/download/v#{version}/Meow-v#{version}-#{arch}.app.zip"
  name "Meow"
  desc "Status bar app for macOS keyboard and mouse sharing over iroh"
  homepage "https://github.com/trchopan/meow"

  depends_on macos: ">= :ventura"

  app "Meow.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Meow.app"],
                   sudo: false
  end
end

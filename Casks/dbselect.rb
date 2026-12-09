cask "dbselect" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "d26e6e07092cb64387f7927f81d3ca3ce9f7142edf02f2f808b77ae3a0a42c4c",
         intel: "2c59e8dcfc73d7fa04216f8303f6d21d5d03fa618795bed0b12011eaa325f3a6"

  url "https://dl.dbselect.app/builds/#{version}/dbSelect-#{version}-mac-#{arch}.dmg"
  name "dbSelect"
  desc "Database client with charts, dashboards, and an MCP server"
  homepage "https://dbselect.app/"

  depends_on macos: :ventura

  app "dbSelect.app"
  binary "#{appdir}/dbSelect.app/Contents/Resources/dbselect"

  zap trash: [
    "~/Library/Application Support/dbselect",
    "~/Library/Preferences/app.dbselect.desktop.plist",
    "~/Library/Saved Application State/app.dbselect.desktop.savedState",
  ]
end

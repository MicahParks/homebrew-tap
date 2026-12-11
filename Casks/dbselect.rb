cask "dbselect" do
  arch arm: "arm64", intel: "x64"

  version "1.0.1"
  sha256 arm:   "0069be60d5eb7f6cc8515a643bc8bd9b9dca5cb9b061b3f22e98e30c9126de11",
         intel: "b7707211c1df2b4749283a49b1f361d964dfc925af85a462dca33d6cab83edd5"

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

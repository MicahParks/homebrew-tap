cask "dbselect" do
  arch arm: "arm64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "64dfa0447ac5fd14f1e579c99080fb1d5503335d5a574efa8eeffa082e09eba2",
         intel: "f505183c27c7ac334ff9cf331ebbe0384ad494616f6c9fe2cbfa769de94b4423"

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

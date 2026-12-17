cask "poppo" do
  version "0.1.0"
  sha256 "67b0d2c69ea82c9a5894040f8737210f5ea68e40a0e1da214e572675d527fd93"

  url "https://github.com/nwiizo/poppo/releases/download/v#{version}/Poppo-macOS-universal.zip"
  name "Poppo"
  desc "Menu bar Pomodoro timer with a CLI and Rex agent activity history"
  homepage "https://github.com/nwiizo/poppo"

  depends_on macos: ">= :monterey"

  app "Poppo.app"
  binary "#{appdir}/Poppo.app/Contents/MacOS/poppo"
end

cask "poppo" do
  version "0.1.0"
  sha256 "67b0d2c69ea82c9a5894040f8737210f5ea68e40a0e1da214e572675d527fd93"

  url "https://github.com/nwiizo/poppo/releases/download/v#{version}/Poppo-macOS-universal.zip"
  name "Poppo"
  desc "Menu bar Pomodoro timer with a CLI and Rex agent activity history"
  homepage "https://github.com/nwiizo/poppo"

  depends_on macos: :monterey

  app "Poppo.app"
  binary "#{appdir}/Poppo.app/Contents/MacOS/poppo"

  caveats <<~EOS
    Open #{appdir}/Poppo.app before running poppo --version.
    The app and CLI share an executable. Apple has not notarized this build,
    so macOS may block both on first launch. For verification and next steps,
    see https://github.com/nwiizo/poppo#first-launch
  EOS
end

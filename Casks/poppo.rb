cask "poppo" do
  version "0.1.1"
  sha256 "2eacd543a1ccc1aef324de9a6116d2ead16344b1ac6026882b3d82b6053e16b7"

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

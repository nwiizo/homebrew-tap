cask "poppo" do
  version "0.1.2"
  sha256 "919e98a955a9439ddaa5471e8329bc075f7ae80ec62a00e917483c8f4c2d9fec"

  url "https://github.com/nwiizo/poppo/releases/download/v#{version}/Poppo-macOS-universal.zip"
  name "Poppo"
  desc "Menu bar Pomodoro timer with a CLI and Rex agent activity history"
  homepage "https://github.com/nwiizo/poppo"

  auto_updates true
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

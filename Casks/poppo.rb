cask "poppo" do
  version "0.1.3"
  sha256 "ac902b8d4e6a825a0ab5e510148e3877869bacb57236ea44a1f43028a9b034b3"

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

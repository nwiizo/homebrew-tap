cask "poppo" do
  version "0.1.4"
  sha256 "d6b81d180d5969374264c056fa624ffb98ea8c0b4ab08ca028e9108df2e1b1ce"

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

cask "collect-screensavers" do
  version "1.1"
  sha256 "ee4c9769ace214d0afeeb5a549536efd681526ac274531286bf63d71b38609b0"

  url "https://collect-hero-c.vercel.app/download/#{version}/Collect-Screensavers.zip"
  name "Collect Screen Savers"
  desc "Real-time 3D Collect screen savers: Collect Chase and Collect Swell"
  homepage "https://collect-hero-c.vercel.app/screensaver"

  livecheck do
    url "https://collect-hero-c.vercel.app/download/latest.txt"
    regex(/^v?(\d+(?:\.\d+)+)\s*$/i)
  end

  depends_on macos: ">= :ventura"

  screen_saver "Collect Screensavers/Collect Chase.saver"
  screen_saver "Collect Screensavers/Collect Swell.saver"

  # The savers are ad-hoc signed until they are notarized; clear the download quarantine so macOS loads them
  # without a Gatekeeper prompt (the files were checked against the sha256 above).
  postflight do
    ["Collect Chase.saver", "Collect Swell.saver"].each do |saver|
      system_command "/usr/bin/xattr",
                     args:         ["-dr", "com.apple.quarantine", "#{Dir.home}/Library/Screen Savers/#{saver}"],
                     must_succeed: false
    end
  end

  uninstall_postflight do
    system_command "/usr/bin/killall", args: ["legacyScreenSaver"], must_succeed: false
  end

  caveats <<~EOS
    Choose Collect Chase or Collect Swell in System Settings → Screen Saver.
  EOS
end

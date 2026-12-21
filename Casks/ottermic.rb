cask "ottermic" do
  version "2.4.1"
  sha256 "c764680c826b46e74ad0438e3856969457ba7309cb804c5aa4173e05e7def970"

  url "https://github.com/egesecgin/homebrew-ottermic/releases/download/v#{version}/SPU.dmg"
  name "SPU"
  desc "Native macOS wireless watch microphone, focus timer, and USB flasher for Waveshare ESP32-S3 AMOLED"
  homepage "https://github.com/egesecgin/homebrew-ottermic"

  depends_on macos: :sonoma
  depends_on arch: :arm64
  depends_on cask: "blackhole-2ch"

  app "SPU.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/SPU.app"],
        must_succeed: false
  end

  caveats <<~EOS
    To set up SPU on this Mac and onboard any Waveshare ESP32-S3-Touch-AMOLED-1.75C watch:
      1. Open SPU from /Applications (and run `sudo killall coreaudiod` or reboot once if BlackHole 2ch was newly installed).
      2. Plug the watch in via USB-C and click "Onboard & Flash" to flash the bundled firmware in ~8 seconds.
      3. Grant Bluetooth access (for BLE audio + telemetry). For WRAT, direct triggering works automatically with no Accessibility permission needed; for other apps, grant Accessibility access for the global ⌃X shortcut.
  EOS

  zap trash: [
    "~/Library/Preferences/com.otteros.spu.plist",
    "~/Library/Preferences/com.otteros.ottermic.plist",
  ]
end

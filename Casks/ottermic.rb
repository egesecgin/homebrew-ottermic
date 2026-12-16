cask "ottermic" do
  version "2.1.0"
  sha256 "d1ccf61c06b20e4210270712bbc2a3a8e8e1eb6c99736ce61ba3c9bccbefed2b"

  url "https://github.com/egesecgin/homebrew-ottermic/releases/download/v#{version}/OtterMic.dmg"
  name "OtterMic"
  desc "Native macOS wireless watch microphone, focus timer, and USB flasher for Waveshare ESP32-S3 AMOLED"
  homepage "https://github.com/egesecgin/homebrew-ottermic"

  depends_on macos: :sonoma
  depends_on cask: "blackhole-2ch"

  app "OtterMic.app"

  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/OtterMic.app"],
                   must_succeed: false
  end

  caveats <<~EOS
    To set up OtterMic on this Mac and onboard any Waveshare ESP32-S3-Touch-AMOLED-1.75C watch:
      1. Open OtterMic from /Applications (and reboot once if BlackHole 2ch was newly installed).
      2. Plug the watch in via USB-C and click "Onboard & Flash" to flash the bundled firmware in ~8 seconds.
      3. Grant Bluetooth access (for BLE audio + telemetry) and Accessibility access (for the global ⌃X shortcut).
  EOS

  zap trash: [
    "~/Library/Preferences/com.otteros.ottermic.plist",
  ]
end

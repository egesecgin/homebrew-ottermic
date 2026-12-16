cask "ottermic" do
  version "2.1.1"
  sha256 "0a5e19450d89eeea6b417a90fc6186972e536f9fe5ec9afb092cf4cc215eaf80"

  url "https://github.com/egesecgin/homebrew-ottermic/releases/download/v#{version}/OtterMic.dmg"
  name "OtterMic"
  desc "Native macOS wireless watch microphone, focus timer, and USB flasher for Waveshare ESP32-S3 AMOLED"
  homepage "https://github.com/egesecgin/homebrew-ottermic"

  depends_on macos: :sonoma
  depends_on cask: "blackhole-2ch"

  app "OtterMic.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/OtterMic.app"],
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

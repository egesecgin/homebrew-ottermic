# Homebrew Tap for OtterMic

One-command installation for **OtterMic** (`OtterMic.app` + `blackhole-2ch` virtual audio driver + bundled Waveshare ESP32-S3-Touch-AMOLED-1.75C firmware & flasher):

```bash
brew install --cask egesecgin/ottermic/ottermic
```

After installation:
1. Open **OtterMic** from `/Applications`.
2. Plug in a Waveshare ESP32-S3-Touch-AMOLED-1.75C over USB-C and use the **Onboard New Watch** wizard to flash prebuilt OtterOS firmware directly (~8 seconds, no Arduino IDE required).
3. Select **OtterMic** as your macOS input device (or click **Set Watch as Mac Input**) and configure your global speech-to-text shortcut (default `⌃X`).

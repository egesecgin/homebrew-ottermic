# Homebrew Tap for SPU

One-command installation for **SPU** (`SPU.app` + `blackhole-2ch` virtual audio driver + bundled Waveshare ESP32-S3-Touch-AMOLED-1.75C firmware & flasher — Apple Silicon, macOS 14 Sonoma+):

```bash
brew install --cask egesecgin/ottermic/spu
```

*(The legacy cask name `egesecgin/ottermic/ottermic` also installs **SPU.app**.)*

After installation:
1. Open **SPU** from `/Applications` (if BlackHole 2ch was newly installed, run `sudo killall coreaudiod` or reboot once).
2. Plug in a Waveshare ESP32-S3-Touch-AMOLED-1.75C over USB-C and use the **Onboard & Flash** wizard to flash prebuilt firmware directly (~8 seconds, no Arduino IDE required).
3. Grant Bluetooth permission. **WRAT** triggers directly with zero Accessibility setup; for other apps, grant Accessibility permission for the global speech-to-text shortcut (default `⌃X`).

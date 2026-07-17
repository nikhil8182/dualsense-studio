# DualSense Studio

A single-file web app that pairs with a PS5 **DualSense** (or DualSense Edge) controller over **WebHID** and exposes every sensor and every driveable control. Runs 100% in the browser, no server round-trips, nothing leaves the machine.

## Run

```bash
./serve.sh          # serves on http://localhost:8000 and opens the browser
./serve.sh 8080     # custom port
```

Then click **Connect controller** and pick “Wireless Controller”.

> WebHID needs a **secure context** and a **Chromium browser** (Chrome / Edge · desktop macOS, Windows, Linux, ChromeOS). Not Safari, not Firefox, not iOS. `file://` may work but `localhost` via `serve.sh` is guaranteed.

## Pairing

- **USB (recommended):** plug in a USB-C **data** cable. Unlocks the built-in **speaker + microphone** (they show up as an audio device).
- **Bluetooth:** hold **Create + PS** until the lightbar double-flashes → pair in OS Bluetooth settings → Connect. Motion + touchpad auto-enable (feature report `0x05`). Speaker/mic are *not* exposed over BT.

## What it reads (sensors)

Analog sticks (+L3/R3) · analog & digital triggers · all 15+ buttons + D-pad · **gyroscope** (3-axis) · **accelerometer** (3-axis) · derived orientation cube · **gesture detection** (shake / flick / twist) · **2-finger touchpad** (1920×1080) · battery % + charge state · adaptive-trigger feedback state · live report rate · raw HID stream.

## What it drives (controls)

- **Dual rumble** motors (+ pulse / heartbeat / ramp / engine patterns)
- **RGB lightbar** (picker + rainbow / breathe)
- **5 player LEDs** (individual + P1–P4 presets)
- **Mic-mute LED**
- **Adaptive triggers** L2 & R2: constant resistance, weapon/gun, vibration, bow, galloping, machine-gun, plus a **raw mode+10-byte** editor for any external effect
- **Recoil** one-shot (weapon effect + rumble kick)
- **Speaker**: test tones (waveform + frequency), frequency sweep, play any audio file *through the controller*
- **Microphone**: live level meter + 5-second record/playback

## Protocol notes

Verified against nondebug’s DualSense Explorer (input/output byte offsets, USB `0x01` / BT `0x31`, BT CRC32 framing) and Nielk1’s trigger-effect encodings. WebHID delivers `event.data` with the report ID already stripped, so USB offsets are 0-based and the Bluetooth full report is the same layout shifted +1. BT output reports carry a CRC32 seeded over `[0xA2, reportId] + payload`; USB output (`0x02`) needs none.

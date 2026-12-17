# Android Scripts & Debloat Utilities (Galaxy A50)

Safe, per-user ADB debloat scripts and custom kernel resources for the **Samsung Galaxy A50 (`SM-A505F/DS`)**.

> **Note:** All package removals use `pm uninstall -k --user 0`, which is non-destructive and completely reversible without a factory reset.

---

## Included Scripts

### 1. Stock One UI 3.1 (CWA2 INS) + Aurora Store Debloat
* **Target:** Samsung Galaxy A50 running Stock One UI 3.1 (Android 11) with Aurora Store replacing Google Play Services/Store.
* **Safety:** Preserves `systemui.bixby2`, `rubin.app`, and `cocktailbarservice` to prevent SystemUI crashes and RescueParty boot loops.
* **Removes:** Bixby, AR Emoji/Stickers, Game Launcher/GOS, Knox/Secure Folder/Samsung Pay, telemetry/OTA agents, Indian regional/carrier preloads, DeX, Galaxy Store, and Google apps.

### 2. FreshROM / A50 General Safe Debloat
* **Target:** Galaxy A50 running FreshROM or One UI ports.
* **Safety:** Separates core safe removals from **Conditional** packages (like browsers, TTS, Find My Mobile, and Android Auto) and keeps critical system/biometric components (`authfw`, `honeyboard`, `themestore`) commented out.

---

## Usage

1. Enable **USB Debugging** in Developer Options on your phone and connect it via USB.
2. Verify ADB detects your device:
   ```bash
   adb devices
   ```
3. Make the script executable and run it:
   ```bash
   chmod +x <script-name>.sh
   ./<script-name>.sh
   ```
4. Reboot your device to verify a clean boot:
   ```bash
   adb reboot
   ```

### Restoring a Removed Package
If you need any removed app back, restore it anytime via ADB:
```bash
adb shell cmd package install-existing <package.name>
```

---

## Custom Kernel Builds (Releases)
Prebuilt **SOVR Kernel v4.3** packages patched for **Android 11 (One UI 3.1)** (`CONFIG_BPF_UNPRIV_DEFAULT_OFF` disabled to fix early-boot `bpfloader` loops) are available under the **Releases** tab, alongside the GPLv2 source diff (`a11_bpf_fix.patch`).


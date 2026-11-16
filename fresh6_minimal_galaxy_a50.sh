#!/usr/bin/env bash

if ! adb get-state 1>/dev/null 2>&1; then
    echo "Error: No ADB device connected."
    exit 1
fi

packages=(
    # --- One UI 6.1.1 Galaxy AI & S24 FE Port Overhead ---
    "com.samsung.android.intellisense"
    "com.samsung.android.aicore"
    "com.google.android.aicore"
    "com.samsung.android.smartsuggestions"
    "com.samsung.android.rubin.app" # Customization Service / Behavioral tracking
    "com.samsung.android.mde.service" # Multi-Device Experience
    "com.samsung.android.continuity" # Continue apps on other devices

    # --- Samsung DeX & Desktop Casting (Heavy RAM overhead on A50) ---
    "com.sec.android.app.desktoplauncher"
    "com.sec.android.desktopmode.uiservice"
    "com.sec.android.desktopcommunity"
    "com.samsung.android.smartmirroring"

    # --- Bixby Voice, Vision & Assistants (Modes & Routines retained) ---
    "com.samsung.android.bixby.agent"
    "com.samsung.android.bixby.wakeup"
    "com.samsung.android.bixbyvision.framework"
    "com.samsung.android.visionintelligence"
    "com.samsung.android.app.settings.bixby"

    # --- Samsung Pass & Auth Framework (Knox already stripped in FreshROM) ---
    "com.samsung.android.authfw"
    "com.samsung.android.samsungpass"
    "com.samsung.android.samsungpassautofill"

    # --- Game Launcher, Tools & GOS ---
    "com.samsung.android.game.gamehome"
    "com.samsung.android.game.gametools"
    "com.samsung.android.game.gos"

    # --- Edge Panels & Live Wallpapers (SnakeOS style minimalism) ---
    "com.samsung.android.app.cocktailbarservice"
    "com.samsung.android.app.clipboardedge"
    "com.samsung.android.app.taskedge"
    "com.samsung.android.service.peoplestripe"
    "com.samsung.android.dynamiclock"

    # --- Stock Samsung Apps Replaced by FOSS / Minimal Alternatives ---
    "com.samsung.android.calendar"
    "com.sec.android.app.popupcalculator"
    "com.sec.android.app.voicenote"
    "com.sec.android.app.music"
    "com.samsung.android.video"
    "com.samsung.android.videolist"
    "com.samsung.android.scloud"
    "com.samsung.android.app.spage" # Samsung Free / Discover
    "com.samsung.android.app.reminder"
    "com.samsung.android.app.notes.addons"
    "com.sec.android.app.sbrowser" # Samsung Internet (if present)

    # --- Tips, Manual & Samsung Members ---
    "com.samsung.android.app.tips"
    "com.sec.android.widgetapp.webmanual"
    "com.samsung.android.voc"

    # --- AR Emoji, Stickers & Camera Gimmicks (Core Camera & Gallery kept) ---
    "com.samsung.android.stickercenter"
    "com.samsung.android.aremoji"
    "com.samsung.android.aremojieditor"
    "com.samsung.android.arzone"
    "com.samsung.android.livestickers"
    "com.sec.android.mimage.avatarstickers"
    "com.samsung.android.ardrawing"

    # --- Telemetry, Diagnostics & Unused Background Services ---
    "com.sec.android.diagmonagent"
    "com.samsung.android.ipsgeofence"
    "com.samsung.android.location"
    "com.samsung.android.smartcallprovider"
    "com.samsung.android.fmm"
    "com.samsung.android.forest" # Digital Wellbeing
    "com.samsung.android.easysetup"
    "com.samsung.android.beaconmanager"
    "com.samsung.android.smartswitch"
    "com.samsung.android.net.wifi.wifiguider"
    "com.samsung.android.networkdiagnostic"

    # --- Sharing, Wearables & Link to Windows ---
    "com.samsung.android.app.simplesharing"
    "com.samsung.android.privateshare"
    "com.samsung.android.mateagent"
    "com.samsung.android.app.watchmanagerstub"
    "com.samsung.android.kidsinstaller"
    "com.microsoft.appmanager"
    "com.samsung.android.mdx"
    "com.samsung.android.mdx.kit"
    "com.samsung.android.mdx.quickboard"

    # --- Non-Essential Google Apps (Play Store & Play Services untouched) ---
    "com.google.android.apps.meetings"
    "com.google.android.googlequicksearchbox"
    "com.android.chrome"
    "com.google.android.youtube"
    "com.google.android.apps.photos"
    "com.google.android.gm"
    "com.google.android.videos"
    "com.google.android.apps.youtube.music"
    "com.google.android.projection.gearhead"
    "com.google.android.feedback"
    "com.google.android.printservice.recommendation"
    "com.google.ar.core"

    # --- Work Profile & ANT+ ---
    "com.android.managedprovisioning"
    "com.dsi.ant.service.socket"
    "com.dsi.ant.plugins.antplus"
    "com.dsi.ant.sample.acquirechannels"
    "com.dsi.ant.server"
)

installed_list=$(adb shell pm list packages --user 0)

for pkg in "${packages[@]}"; do
    if echo "$installed_list" | grep -q "^package:${pkg}$"; then
        echo -e "\033[0;36mRemoving:\033[0m $pkg"
        adb shell pm uninstall -k --user 0 "$pkg"
    fi
done

echo -e "\n\033[0;32mMinimal debloat complete. Reboot recommended.\033[0m"
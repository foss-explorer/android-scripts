#!/usr/bin/env bash

if ! adb get-state 1>/dev/null 2>&1; then
    echo "Error: No ADB device connected."
    exit 1
fi

packages=(
    # --- Galaxy AI, On-Device LLM & Intelligence Engines (One UI 6.1.1) ---
    "com.samsung.android.aicore"
    "com.google.android.aicore"
    "com.samsung.android.intellisense"
    "com.samsung.android.smartsuggestions"
    "com.samsung.android.rubin.app"                 # Customization Service (AI profiling)
    "com.samsung.android.mocca"                     # Context/AI engine
    "com.samsung.android.wifi.ai"                   # Intelligent Wi-Fi AI
    "com.samsung.android.visionintelligence"        # Bixby Vision / AI image analysis
    "com.samsung.android.bixbyvision.framework"
    "com.samsung.android.visual.cloudcore"          # Galaxy AI cloud photo processing (Sketch to Image / Portrait Studio)
    "com.samsung.android.wallpaper.res"             # Generative AI Wallpaper assets (keep themecenter)
    "com.samsung.android.app.interpreter"           # Galaxy AI Interpreter
    "com.samsung.android.callassistant"             # Live Translate / Call Assist
    "com.samsung.android.honeyboard"                # Samsung Keyboard AI Writing/Chat Assist (install a FOSS keyboard like HeliBoard/FlorisBoard first!)

    # --- Circle to Search & Google Assistant AI ---
    "com.google.android.googlequicksearchbox"       # Powers Circle to Search & Google Assistant
    "com.google.android.apps.bard"                  # Gemini app (if bundled)
    "com.google.android.as"                         # Android System Intelligence (AI captions/smart replies)
    "com.google.android.as.oss"                     # Private Compute Services

    # --- Multi-Device & S24 FE Port Overhead (mcfds intentionally excluded!) ---
    "com.samsung.android.mde.service"
    "com.samsung.android.continuity"
    "com.sec.android.app.desktoplauncher"           # Samsung DeX
    "com.sec.android.desktopmode.uiservice"
    "com.sec.android.desktopcommunity"
    "com.samsung.android.smartmirroring"

    # --- Bixby Voice & Routines AI (Modes & Routines retained) ---
    "com.samsung.android.bixby.agent"
    "com.samsung.android.bixby.wakeup"
    "com.samsung.android.app.settings.bixby"

    # --- Samsung Pass & Auth Framework ---
    "com.samsung.android.authfw"
    "com.samsung.android.samsungpass"
    "com.samsung.android.samsungpassautofill"

    # --- Game Launcher, Tools & GOS ---
    "com.samsung.android.game.gamehome"
    "com.samsung.android.game.gametools"
    "com.samsung.android.game.gos"

    # --- Edge Panels & Dynamic Lockscreen ---
    "com.samsung.android.app.cocktailbarservice"
    "com.samsung.android.app.clipboardedge"
    "com.samsung.android.app.taskedge"
    "com.samsung.android.service.peoplestripe"
    "com.samsung.android.dynamiclock"

    # --- Stock Samsung Apps ---
    "com.samsung.android.calendar"
    "com.sec.android.app.popupcalculator"
    "com.sec.android.app.voicenote"
    "com.sec.android.app.music"
    "com.samsung.android.video"
    "com.samsung.android.videolist"
    "com.samsung.android.scloud"
    "com.samsung.android.app.spage"
    "com.samsung.android.app.reminder"
    "com.samsung.android.app.notes.addons"
    "com.sec.android.app.sbrowser"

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

    # --- Telemetry, Diagnostics & Unused Services ---
    "com.sec.android.diagmonagent"
    "com.samsung.android.ipsgeofence"
    "com.samsung.android.location"
    "com.samsung.android.smartcallprovider"
    "com.samsung.android.fmm"
    "com.samsung.android.forest"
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

echo -e "\n\033[0;32mMinimal + No-AI debloat complete. Reboot recommended.\033[0m"

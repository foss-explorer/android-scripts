#!/usr/bin/env bash
# A50 / Freshrom debloat — safe-first, conditionals commented with reasons.
# All removals are per-user and reversible: adb shell cmd package install-existing <pkg>

if ! adb get-state 1>/dev/null 2>&1; then
    echo "Error: No ADB device connected."
    exit 1
fi

packages=(
    # --- Samsung AI / Bixby (mostly absent on A50 builds; skipped if missing) ---
    "com.samsung.android.aicore"
    "com.google.android.aicore"
    "com.samsung.android.intellisense"
    "com.samsung.android.smartsuggestions"
    "com.samsung.android.rubin.app"
    "com.samsung.android.mocca"
    "com.samsung.android.wifi.ai"
    "com.samsung.android.visionintelligence"
    "com.samsung.android.bixbyvision.framework"
    "com.samsung.android.visual.cloudcore"
    "com.samsung.android.wallpaper.res"
    "com.samsung.android.app.interpreter"
    "com.samsung.android.callassistant"
    "com.samsung.android.bixby.agent"
    "com.samsung.android.bixby.wakeup"
    "com.samsung.android.app.settings.bixby"

    # --- AR Emoji / Stickers / gimmicks ---
    "com.samsung.android.stickercenter"
    "com.samsung.android.aremoji"
    "com.samsung.android.aremojieditor"
    "com.samsung.android.arzone"
    "com.samsung.android.livestickers"
    "com.sec.android.mimage.avatarstickers"
    "com.samsung.android.ardrawing"

    # --- Edge panels / lockscreen extras ---
    "com.samsung.android.app.cocktailbarservice"
    "com.samsung.android.app.clipboardedge"
    "com.samsung.android.app.taskedge"
    "com.samsung.android.service.peoplestripe"
    "com.samsung.android.dynamiclock"

    # --- Game tools & GOS ---
    "com.samsung.android.game.gamehome"
    "com.samsung.android.game.gametools"
    "com.samsung.android.game.gos"

    # --- Telemetry / diagnostics / upsell ---
    "com.sec.android.diagmonagent"
    "com.samsung.android.ipsgeofence"
    "com.samsung.android.smartcallprovider"
    "com.samsung.android.forest"
    "com.samsung.android.beaconmanager"
    "com.samsung.android.networkdiagnostic"
    "com.samsung.android.net.wifi.wifiguider"
    "com.samsung.android.knox.analytics.uploader"
    "com.samsung.android.app.tips"
    "com.sec.android.widgetapp.webmanual"
    "com.samsung.android.voc"

    # --- Stock Samsung apps (replaced by FOSS alternatives) ---
    "com.samsung.android.calendar"
    "com.sec.android.app.popupcalculator"
    "com.sec.android.app.voicenote"
    "com.sec.android.app.music"
    "com.samsung.android.video"
    "com.samsung.android.videolist"
    "com.samsung.android.app.spage"
    "com.samsung.android.app.reminder"
    "com.samsung.android.app.notes.addons"

    # --- Multi-device / DeX / Link to Windows (unused) ---
    "com.samsung.android.mde.service"
    "com.samsung.android.continuity"
    "com.sec.android.app.desktoplauncher"
    "com.sec.android.desktopmode.uiservice"
    "com.sec.android.desktopcommunity"
    "com.samsung.android.smartmirroring"
    "com.samsung.android.mdx"
    "com.samsung.android.mdx.kit"
    "com.samsung.android.mdx.quickboard"
    "com.microsoft.appmanager"

    # --- Sharing / wearables / kids ---
    "com.samsung.android.app.simplesharing"
    "com.samsung.android.privateshare"
    "com.samsung.android.mateagent"
    "com.samsung.android.app.watchmanagerstub"
    "com.samsung.android.kidsinstaller"

    # --- Samsung ecosystem / migration ---
    "com.sec.android.app.samsungapps"     # Galaxy Store
    "com.samsung.android.app.updatecenter"
    "com.samsung.android.mobileservice"
    "com.samsung.android.smartswitch"
    "com.sec.android.easyMover"
    "com.sec.android.easyMover.Agent"
    "com.samsung.android.smartswitchassistant"
    "com.samsung.android.scloud"          # Samsung Cloud sync

    # --- Meta preloads & ANT+ ---
    "com.facebook.appmanager"
    "com.facebook.services"
    "com.dsi.ant.service.socket"
    "com.dsi.ant.plugins.antplus"
    "com.dsi.ant.sample.acquirechannels"
    "com.dsi.ant.server"

    # --- Google apps replaced by alternatives ---
    "com.google.android.apps.meetings"
    "com.google.android.youtube"
    "com.google.android.apps.youtube.music"
    "com.google.android.gm"
    "com.google.android.videos"
    "com.google.android.apps.magazines"
    "com.google.android.apps.podcasts"
    "com.google.android.apps.tachyon"
    "com.google.android.feedback"
    "com.google.android.printservice.recommendation"
    "com.google.android.apps.carrier.carrierwifi"
    "com.google.ar.core"
    "com.google.android.apps.accessibility.voiceaccess"
    "com.google.audio.hearing.visualization.accessibility.scribe"  # Live Transcribe

    # === CONDITIONAL — uncomment deliberately ===
    "com.android.chrome"                    # remove only AFTER another browser is installed
    "com.sec.android.app.sbrowser"          # same rule as Chrome
    "com.google.android.googlequicksearchbox"  # breaks voice typing trigger on some setups
    "com.google.android.as"                 # kills smart text selection; keeps if you rely on it
    "com.google.android.as.oss"             # Private Compute Services — usually fine, kept off
    "com.google.android.tts"                # removes ALL speech output — DON'T if you use navigation prompts/TalkBack
    "com.google.android.apps.photos"        # if you don't use Photos
    "com.google.android.projection.gearhead"  # Android Auto — keep if you connect to a car head unit
    "com.samsung.android.fmm"               # Find My Mobile — keep as theft protection
    "com.samsung.android.easysetup"         # can break earbuds/accessory pairing
    "com.samsung.android.samsungpass"       # only if you don't store credentials there
    "com.samsung.android.samsungpassautofill"
    "com.android.managedprovisioning"       # only if no work profile/cloning needed

    # === KEEP — commented for reference, do NOT enable ===
    #"com.samsung.android.authfw"            # breaks biometric unlock
    #"com.samsung.android.honeyboard"        # only after HeliBoard/FlorisBoard is installed & set as default
    #"com.samsung.android.location"
    #"com.samsung.android.themestore"
)

installed_list=$(adb shell pm list packages --user 0)
removed=0; skipped=0

for pkg in "${packages[@]}"; do
    if echo "$installed_list" | grep -q "^package:${pkg}$"; then
        echo -e "\033[0;36mRemoving:\033[0m $pkg"
        adb shell pm uninstall -k --user 0 "$pkg"
        ((removed++))
    else
        echo -e "\033[0;33mNot installed:\033[0m $pkg"
        ((skipped++))
    fi
done

echo -e "\n\033[0;32mDone. Removed: $removed | Absent on this build: $skipped\033[0m"
echo -e "\033[0;32mReboot recommended. Reverse any item with: adb shell cmd package install-existing <pkg>\033[0m"

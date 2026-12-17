#!/usr/bin/env bash
# Galaxy A50 (SM-A505F/DS) Stock One UI 3.1 (CWA2 INS) + SOVR 4.3 + Aurora Store
# Safe-tested: Excludes One UI 3.1 SystemUI/Settings dependencies to prevent RescueParty loops

if ! adb get-state 1>/dev/null 2>&1; then
    echo "Error: No ADB device connected."
    exit 1
fi

packages=(
    # --- Bixby & Samsung AI (keeps systemui.bixby2 & rubin.app so SystemUI/Settings never crash) ---
    "com.samsung.android.visionintelligence"
    "com.samsung.android.bixbyvision.framework"
    "com.samsung.android.bixby.agent"
    "com.samsung.android.bixby.agent.dummy"
    "com.samsung.android.bixby.service"
    "com.samsung.android.bixby.wakeup"
    "com.samsung.android.app.settings.bixby"
    "com.samsung.android.app.routines"

    # --- AR Emoji, AR Zone & Stickers (keeps cocktailbarservice so SystemUI never crashes) ---
    "com.samsung.android.stickercenter"
    "com.samsung.android.aremoji"
    "com.samsung.android.aremojieditor"
    "com.samsung.android.arzone"
    "com.samsung.android.livestickers"
    "com.sec.android.mimage.avatarstickers"
    "com.samsung.android.ardrawing"
    "com.samsung.android.app.clipboardedge"
    "com.samsung.android.app.taskedge"
    "com.samsung.android.service.peoplestripe"
    "com.samsung.android.dynamiclock"

    # --- Game Launcher & GOS ---
    "com.samsung.android.game.gamehome"
    "com.samsung.android.game.gametools"
    "com.samsung.android.game.gos"

    # --- Secure Folder, Samsung Wallet / Pay & Pass ---
    "com.samsung.knox.securefolder"
    "com.samsung.android.knox.containercore"
    "com.samsung.android.knox.containeragent"
    "com.samsung.android.knox.pushmanager"
    "com.samsung.knox.keychain"
    "com.samsung.android.spay"
    "com.samsung.android.spayfw"
    "com.samsung.android.spaymini"
    "com.samsung.android.samsungpass"
    "com.samsung.android.samsungpassautofill"

    # --- Telemetry, Diagnostics, LogWriter & OTA ---
    "com.sec.android.diagmonagent"
    "com.sec.android.logwriter"
    "com.samsung.android.securitylogagent"
    "com.samsung.android.ipsgeofence"
    "com.samsung.android.forest"
    "com.samsung.android.beaconmanager"
    "com.samsung.android.networkdiagnostic"
    "com.samsung.android.net.wifi.wifiguider"
    "com.samsung.android.knox.analytics.uploader"
    "com.samsung.android.app.tips"
    "com.sec.android.widgetapp.webmanual"
    "com.samsung.android.voc"
    "com.samsung.android.sdm.config"
    "com.sec.android.soagent"
    "com.wssyncmldm"

    # --- Indian Regional Bloat, Samsung Max & Partner Stubs ---
    "com.mygalaxy"
    "com.opera.max.oem"
    "com.opera.max.preinstall"
    "com.aura.oobe.samsung"
    "com.ironsource.appcloud.oobe.h"
    "com.netflix.partner.activation"
    "com.netflix.mediaclient"
    "com.microsoft.office.officehubrow"
    "com.microsoft.skydrive"
    "com.linkedin.android"
    "com.facebook.appmanager"
    "com.facebook.services"
    "com.facebook.system"
    "com.flipkart.android"
    "in.amazon.mShop.android.shopping"
    "com.amazon.mShop.android.shopping"

    # --- Non-Essential Samsung Apps (Keeps Phone, Messages, Contacts, Clock, Camera, Radio, Gallery, Files, Themes) ---
    "com.samsung.android.calendar"
    "com.sec.android.app.popupcalculator"
    "com.sec.android.app.voicenote"
    "com.sec.android.app.music"
    "com.samsung.android.video"
    "com.samsung.android.videolist"
    "com.samsung.android.app.spage"
    "com.samsung.android.app.reminder"
    "com.samsung.android.app.notes.addons"
    "com.sec.android.app.sbrowser"

    # --- Multi-Device, DeX & Link to Windows ---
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

    # --- Samsung Ecosystem, Cloud & Galaxy Store ---
    "com.samsung.android.privateshare"
    "com.samsung.android.mateagent"
    "com.samsung.android.app.watchmanagerstub"
    "com.samsung.android.kidsinstaller"
    "com.sec.android.app.samsungapps"
    "com.sec.android.widgetapp.samsungapps"
    "com.samsung.android.app.updatecenter"
    "com.samsung.android.mobileservice"
    "com.samsung.android.smartswitch"
    "com.sec.android.easyMover"
    "com.sec.android.easyMover.Agent"
    "com.samsung.android.smartswitchassistant"
    "com.samsung.android.scloud"

    # --- ANT+ & Google Bloat (Tailored for Aurora Store) ---
    "com.dsi.ant.service.socket"
    "com.dsi.ant.plugins.antplus"
    "com.dsi.ant.sample.acquirechannels"
    "com.dsi.ant.server"
    "com.android.vending"
    "com.android.chrome"
    "com.google.android.googlequicksearchbox"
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
    "com.google.audio.hearing.visualization.accessibility.scribe"
    "com.google.android.onetimeinitializer"
    "com.google.android.partnersetup"
    "com.google.android.syncadapters.contacts"
    "com.google.android.syncadapters.calendar"
    "com.google.android.gms.location.history"
    "com.google.android.tts"
    "com.google.android.apps.photos"
    "com.google.android.projection.gearhead"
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
echo -e "\033[0;32mReboot once to verify clean boot: adb reboot\033[0m"

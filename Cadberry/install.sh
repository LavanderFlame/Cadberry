#!/bin/bash

# Print the logo
print_logo() {
    cat << "EOF"
  ____          _ _                          
 / ___|__ _  __| | |__   ___ _ __ _ __ _   _ 
| |   / _` |/ _` | '_ \ / _ \ '__| '__| | | |
| |__| (_| | (_| | |_) |  __/ |  | |  | |_| | Made by: Lavander
 \____\__,_|\__,_|_.__/ \___|_|  |_|   \__, |
                                       |___/  

EOF
}

# safe exec function
run_or_skip() {
    echo "==> $1"
    shift
    "$@" || echo "⚠️  Failed: $1 — skipping..."
}

# Clear screen and show logo
clear
print_logo

#Installing RPM Fusion
run_or_skip "Installing RPM Fusion" sudo dnf install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
run_or_skip "Installing more RPM Fusion items" sudo dnf group upgrade core && sudo dnf4 group install core

# Update system
run_or_skip "Updating system" sudo dnf upgrade -y

#Install App Image item
run_or_skip "Installing App Image item" sudo dnf install -y fuse 

#Install Media Codecs
run_or_skip "Installing Media Codecs" sudo dnf4 group install -y multimedia  && sudo dnf swap 'ffmpeg-free' 'ffmpeg' --allowerasing && sudo dnf upgrade @multimedia --setopt="install_weak_deps=False" --exclude=PackageKit-gstreamer-plugin && sudo dnf group install -y sound-and-video 

#H/W Video Decoding with VA-API
run_or_skip "Installing VA-API" sudo dnf install -y ffmpeg-libs libva libva-utils

#Install AMD Graphics
run_or_skip "Installing AMD Drivers" sudo dnf swap -y mesa-va-drivers mesa-va-drivers-freeworld && sudo dnf swap mesa-vdpau-drivers mesa-vdpau-drivers-freeworld && sudo dnf swap -y mesa-va-drivers.i686 mesa-va-drivers-freeworld.i686 && sudo dnf swap -y mesa-vdpau-drivers.i686 mesa-vdpau-drivers-freeworld.i686

#Firefox shit
run_or_skip "Firefox stuff" sudo dnf install -y openh264 gstreamer1-plugin-openh264 mozilla-openh264 && sudo dnf config-manager setopt fedora-cisco-openh264.enabled=1
run_or_skip "Removing default firefox start page" sudo rm -f /usr/lib64/firefox/browser/defaults/preferences/firefox-redhat-default-prefs.js

# -------------------------------
# PACKAGES
# -------------------------------
run_or_skip "For Sway OSD" dnf copr enable erikreider/SwayNotificationCenter
run_or_skip "For Sway NC" dnf copr enable erikreider/swayosd
run_or_skip "Installing Packages" sudo dnf install -y hyprland \ 
    kitty \
    waybar \
    rofi \
    mpv \
    grim \
    slurp \ 
    swappy \
    steam \ 
    wl-clipboard \
    cliphist \ 
    rofimoji \
    wlogout \
    swayosd \
    alsa-lib-devel \
    fftw3-devel \ 
    pulseaudio-libs-devel \
    libtool \
    iniparser-devel \
    pkgconf \
    wf-recorder \ 
    SwayNotificationCenter \
    blueman \ 
    bluez-utils \
    hyprlock \
    fastfetch \ 
    python3 \
    python3-pip \ 
    pipx

echo "Remember to install Winboats"
echo "Remember to install VirtualBox if necessary" 

run_or_skip sudo pip3 install pywal

# -------------------------------
# FLATPAK + FLATHUB
# -------------------------------

run_or_skip "Installing Flatpak" sudo pacman -S flatpak --noconfirm
run_or_skip "Adding Flathub" flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo && flatpak remote-add --user --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

echo "==> Installing Flatpaks..."
flatpak install -y flathub \
    app.zen_browser.zen \
    com.github.tchx84.Flatseal \
    io.github.peazip.PeaZip \
    dev.vencord.Vesktop \
    com.visualstudio.code \
    com.spotify.Client \
    org.kde.krita \
    org.azahar_emu.Azahar \
    org.gnome.clocks \
    com.obsproject.Studio || echo "⚠️ Some flatpaks failed — continuing."

echo "==> Copying configs ..."
cp -rf ~/Downloads/Cadberry/hyprland.conf ~/.config/hypr/
cp -rf ~/Downloads/Cadberry/hyprlock.conf ~/.config/hypr/

echo "==> Install complete. Your system is now extra sweet~ 🍫"
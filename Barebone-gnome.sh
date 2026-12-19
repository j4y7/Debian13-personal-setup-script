#!/usr/bin/env bash

set -e

gnome() {
    sudo apt install -y \
        gnome-shell \
        mutter \
        gnome-session \
        nautilus \
        git \
        wget \
        curl \
        nano \
        gnome-control-center \
        network-manager \
        pipewire-audio \
        wireplumber \
        cups \
        evince \
        gdm3 \
        gnome-backgrounds \
        gnome-keyring \
        gnome-menus \
        gnome-sushi \
        ptyxis \
        gnome-text-editor \
        gsettings-desktop-schemas \
        gstreamer1.0-packagekit \
        gstreamer1.0-packagekit \
        libgstreamer-plugins-base1.0-0 \
        libgstreamer1.0-0 \
        libopus0 \
        liborc-0.4-0t64 \
        libtheoradec1 \
        libtheoraenc1 \
        libvisual-0.4-0 \
        gvfs \
        gvfs-backends \
        libcanberra-pulse \
        libglib2.0-bin \
        libpam-gnome-keyring \
        loupe \
        system-config-printer-common \
        system-config-printer-udev \
        zenity \
        gnome-user-share \
        low-memory-monitor \
        rygel-playbin \
        rygel-tracker \
                
}

apps() {
    sudo apt install -y \
        vlc \
        libreoffice \
        
}

echo "Updating package lists..."
sudo apt update

echo "Upgrading existing packages..."
sudo apt upgrade -y

echo "Installing specified applications..."
sudo apt install -y "${PACKAGES[@]}"

echo "Cleaning up unused dependencies..."
sudo apt autoremove -y

echo "All done!"

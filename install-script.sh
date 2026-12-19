#!/usr/bin/env bash
LOG_FILE="/var/log/install-script.log"

log() {
    local level="$1"
    shift
    local message="$*"
    local timestamp
    timestamp=$(date +"%Y-%m-%d %H:%M:%S")
    
    # Print to console and append to log file
    echo "[$timestamp] [$level] $message" | tee -a "$LOG_FILE"
}

echo "Debian13 Custom Script"

echo "..."

sleep 1

echo "Setting Up Aliases..."

echo "adding alias for apt install..."

sleep 1

alias add='sudo apt install -y'

echo "..."

echo "adding alias for update..."

sleep 1

alias upd='sudo apt update && sudo apt upgrade'

echo "..."

echo "adding alias for purge..."

sleep 1

alias remove='sudo apt purge'

echo "..."

echo "add alias for autoremove"

sleep 1

alias clean='sudo apt autoremove'

echo "..."

echo "adding alias for deleting file..."

sleep 1

alias delete='rm -rf'

echo "..."

echo "aliases done..."

sleep 2

echo "Updating system"

sudo apt update && sudo apt upgrade

echo "update done..."

echo "Adding contrib and non-free repo..."

sudo sed -i -E '/^deb(-src)?\s+.*trixie/ { /contrib/! s/$/ contrib/; /non-free([^a-zA-Z0-9_-]|$)/! s/$/ non-free/ }' /etc/apt/sources.list && sudo apt update

echo "..."

sleep 1

echo "Updating Repos"


sudo apt update && sudo apt upgrade

echo "..."

echo "Repo added..."

echo "Installing Codecs..."

sudo apt install -y \
  ffmpeg \
  libavcodec-extra \
  libavformat-extra \
  gstreamer1.0-plugins-base \
  gstreamer1.0-plugins-good \
  gstreamer1.0-plugins-bad \
  gstreamer1.0-plugins-ugly \
  gstreamer1.0-libav \
  gstreamer1.0-vaapi \
  ffmpegthumbnailer

echo "..."

sleep 2

echo "Done..."

sleep 2

echo "Adding Backports-repo..."

sudo tee /etc/apt/sources.list.d/debian-backports.sources > /dev/null <<'EOF'
Types: deb deb-src
URIs: http://deb.debian.org/debian
Suites: trixie-backports
Components: main contrib non-free non-free-firmware
Enabled: yes
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg
EOF

echo "..."

sleep 2

echo "Done"

sleep 2

echo "Updating Repos..."

sudo apt update && sudo apt upgrade

sleep 5

echo "Done..."

sleep 5

echo "Adding Sysctl Tweaks..."

sleep 5

sudo tee /etc/sysctl.d/99-custom.conf > /dev/null <<'EOF'
vm.swappiness = 10
net.ipv4.ip_forward = 1
fs.file-max = 2097152
# Set TCP Receive Memory (min, default, max) in bytes
net.ipv4.tcp_rmem = 4096 87380 67108864
# Set TCP Send Memory (min, default, max) in bytes
net.ipv4.tcp_wmem = 4096 65536 67108864
# Enable TCP window scaling (required for larger windows)
net.ipv4.tcp_window_scaling = 1
# Increase the size of the socket listen queue backlog
net.core.somaxconn = 65535
# Increase the maximum total buffer-space allocatable
net.core.rmem_max = 67108864
net.core.wmem_max = 67108864
# Enable time-wait state recycling and reuse
net.ipv4.tcp_tw_reuse = 1
# Reduce the time TCP sockets stay in the FIN-WAIT-2 state
net.ipv4.tcp_fin_timeout = 30
# Enable TCP Fast Open (0=disabled, 1=client, 2=server, 3=both)
net.ipv4.tcp_fastopen = 3
# Increase the size of the SYN backlog queue
net.ipv4.tcp_max_syn_backlog = 16384
# Enable SYN Cookies (mitigation for SYN floods)
net.ipv4.tcp_syncookies = 1
# Increase the number of times to retry sending SYNACKs
net.ipv4.tcp_synack_retries = 2
# Enable heuristic overcommit mode (default)
vm.overcommit_memory = 0
# Set the ratio of physical memory allowed for overcommit (50% headroom)
vm.overcommit_ratio = 50
# Start background writeback when 5% of memory is dirty
vm.dirty_background_ratio = 5
# Block incoming writes when 10% of memory is dirty
vm.dirty_ratio = 10
EOF

echo "File created..."

sleep 3

echo "Executing Sysctl-tweaks"

sudo sysctl --system

sleep 3

echo "Done..."

echo "Printer-driver..."

sudo apt  install printer-driver-gutenprint

sleep 3

echo "Adding Flatpak..."

sudo apt install flatpak

echo "..."

sleep 3

echo "Adding flathub Repo"

flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

echo "..."

echo "Done..."

sleep 3

echo "Installing latest Chrome Browser"

sleep 3

echo "fetching additional files..."

sudo apt install wget -y

echo "fetching the latest chrome browser..."

wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb

echo "..."

sleep3

echo "..."

sleep 2

echo "Installing Chrome"

sudo apt install ./google-chrome-stable_current_amd64.deb

echo "Done..."

echo "Installing kernel and drivers from backports"

sudo apt install -t trixie-backports mesa-vulkan-drivers libglx-mesa0 libgl1-mesa-dri
sudo apt install -t trixie-backports mesa-opencl-icd mesa-va-drivers mesa-vdpau-drivers
sudo apt install -t trixie-backports linux-image-amd64

echo "Done..."

sleep 4

echo "Rebooting system to apply changes..."

sleep 4

echo "3"

sleep 3

echo "2"

sleep 2

echo "1"

sleep 3

sudo reboot

echo "=== Setup done at $(date) ===" >> "$LOGFILE"

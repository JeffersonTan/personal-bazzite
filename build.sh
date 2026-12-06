#!/bin/bash

set -ouex pipefail

RELEASE="$(rpm -E %fedora)"

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/39/x86_64/repoview/index.html&protocol=https&redirect=1

# this installs a package from fedora repos
# dnf install screen
dnf install android-tools
dnf install docker-compose
dnf install dnf-plugins-core
dnf install hplip
dnf install hplip-common
dnf install hplip-gui
dnf install hplip-libs
dnf install ImageMagick
dnf install ImageMagick-heic
dnf install ImageMagick-libs
dnf install libheif
dnf install libjxl-utils
dnf install nodejs
dnf install powerline-fonts
dnf install virt-manager
dnf install zsh
dnf install zoxide
dnf install virt-manager
dnf install virt-manager-common
dnf install libvirt-daemon-kvm
dnf install libvirt-glib
dnf install libvirt-ssh-proxy
dnf install NetworkManager-l2tp-gnome

### Install HP drivers
# echo "Installing HP bullcrap"

# dnf install /tmp/hplip-plugin-latest-1.x86_64.rpm

# this would install a package from rpmfusion
# dnf install vlc

#### Example for enabling a System Unit File

systemctl enable podman.socket

# Install lsfg-vk
# wget -c https://copr.fedorainfracloud.org/coprs/jackgreiner/lsfg-vk-git/repo/fedora-42/jackgreiner-lsfg-vk-git-fedora-42.repo && mv "jackgreiner-lsfg-vk-git-fedora-42.repo" "/etc/yum.repos.d/_copr_jackgreiner-lsfg-vk-git-fedora-42.repo"
# dnf install lsfg-vk-ui

# ### Install Windscribe
# echo "Installing Windscribe VPN"

# PACKAGE_NAME="Windscribe"
# PACKAGE_OPT_NAME="windscribe"
# UNPACK_PATH="/tmp/${PACKAGE_NAME}"
# OPT_PATH="/usr/lib/${PACKAGE_OPT_NAME}"

# mkdir -p /var/opt

# curl -Lo windscribe.rpm https://windscribe.com/install/desktop/linux_rpm_x64
# dnf install windscribe.rpm

# mv "/opt/$PACKAGE_OPT_NAME" "$OPT_PATH"

# ln -s "${OPT_PATH}/Windscribe" /usr/bin

# # Register path symlink
# # We do this via tmpfiles.d so that it is created by the live system.
# # use \x20 for whitespace as spec.
# cat >/usr/lib/tmpfiles.d/windscribe.conf <<EOF
# L  /opt/windscribe /usr/lib/windscribe
# EOF

# Enable systemd unit(s)
# systemctl enable windscribe-helper

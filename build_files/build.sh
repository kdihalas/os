#!/bin/bash

set -ouex pipefail

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/39/x86_64/repoview/index.html&protocol=https&redirect=1

### INSTALL ghostty COPR Repositories
dnf5 -y copr enable scottames/ghostty
dnf5 -y install ghostty

### INSTALL Development Libraries
dnf5 -y  group install c-development development-tools 
dnf5 -y install llvm-devel clang

### INSTALL ChatGPT Desktop
wget https://persistent.oaistatic.com/codex-app-prod/linux/rpm/latest/chatgpt.x86_64.rpm
dnf5 -y install ./chatgpt.x86_64.rpm
rm -rf ./chatgpt.x86_64.rpm

### Remove Ptyxis ###
dnf5 -y remove ptyxis

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

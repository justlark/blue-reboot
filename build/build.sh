#!/usr/bin/env bash

set -ouex pipefail

# Copy into the filesystem.
cp --archive --verbose --force /ctx/system/. /

# Add the Flathub flatpakref to the image.
mkdir --parents /etc/flatpak/remotes.d/
curl --retry 3 --location --output /etc/flatpak/remotes.d/flathub.flatpakrepo https://dl.flathub.org/repo/flathub.flatpakrepo

# Fedora ships with a service which adds the Fedora Flatpak remote on boot.
systemctl disable flatpak-add-fedora-repos.service

# On first boot, replace the Fedora Flatpak remote with the Flathub remote and
# install default flatpaks.
systemctl enable flatpak-add-flathub-repos.service flatpak-preinstall.service

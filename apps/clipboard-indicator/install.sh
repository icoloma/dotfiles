#!/bin/bash
# Clipboard Indicator is a clipboard manager that works on Wayland, as a GNOME Shell extension
# https://extensions.gnome.org/extension/779/clipboard-indicator/

EXTENSION="clipboard-indicator@tudmotu.com"

# Extension Manager: search, configure and update extensions
sudo apt-get -y install gnome-shell-extension-manager

if ! gnome-extensions list | grep -qxF "$EXTENSION"; then
  echo "Installing Clipboard Indicator (GNOME will ask for confirmation)"
  # Downloads the version that matches the running GNOME Shell, and enables it
  gdbus call --session --timeout 300 \
    --dest org.gnome.Shell.Extensions \
    --object-path /org/gnome/Shell/Extensions \
    --method org.gnome.Shell.Extensions.InstallRemoteExtension "$EXTENSION"
fi

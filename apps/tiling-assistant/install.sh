#!/bin/bash
# Tiling Assistant is the GNOME Shell extension that Ubuntu ships to snap windows

# By default, focusing a tiled window also raises the other windows of its tile group and marks them as
# recently used, so pressing Alt+Tab twice does not return to the previous window
gsettings set org.gnome.shell.extensions.tiling-assistant enable-raise-tile-group false

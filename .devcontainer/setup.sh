#!/usr/bin/env bash
# Regla de sudo para el día 7 (permite usar sudo -u con otros usuarios dentro del codespace de clase)
set -e
echo "$(whoami) ALL=(ALL) NOPASSWD:ALL" > /tmp/m01
sudo visudo -cf /tmp/m01
sudo install -m 440 /tmp/m01 /etc/sudoers.d/m01
rm /tmp/m01

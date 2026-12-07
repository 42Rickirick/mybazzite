#!/usr/bin/env bash
set -euxo pipefail

# Repos: check which COPRs actually carry F45 builds first (see note below)
dnf5 -y copr enable avengemedia/dms

dnf5 -y install niri dms dms-greeter quickshell ghostty gparted wev rsms-inter-vf-fonts

# Fail the build, not your laptop, if DMS is broken
test -f /usr/share/quickshell/dms/shell.qml
test -d /usr/share/quickshell/dms/DankCommon/Common
dms --version

# Don't leave repos enabled in the final image
dnf5 -y copr disable avengemedia/dms

systemctl --global add-wants niri.service dms.service

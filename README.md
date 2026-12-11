# lxqt-pacstall

### Is only recommended for Ubuntu ≥ 25.04 and Debian ≥ 13.0

#### Prerequisites

- Pacstall: https://pacstall.dev/
- CMake

#### Usage

- To build and install all of LXQt -git: `sudo ./install.sh all`

- To build and install only individual packages: `sudo ./install.sh lximage-qt-git`, `sudo ./install.sh lxqt-config-git`, ...

  Note: Installing individually may fail due to unmet LXQt -git dependencies.

- To update all installed packages to the most recent commits: `sudo ./update.sh`

- To remove unneeded build dependencies: `sudo apt autopurge`

#### TODO
- Re-add PyQt6 bindings to qtermwidget
- Re-add check() to libdbusmenu-lxqt and libqtxdg

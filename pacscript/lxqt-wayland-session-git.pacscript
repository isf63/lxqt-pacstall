# Maintainer: isf63 <@>

_pkgname=lxqt-wayland-session
pkgname=$_pkgname-git
pkgver=0.git
pkgrel=1
pkgdesc='Files needed for the LXQt Wayland Session'
arch=('any')
url='https://github.com/lxqt/lxqt-wayland-session'
# see https://github.com/lxqt/lxqt-wayland-session/blob/master/LICENSE for more details
license=(
  'custom:LGPL-2.1-only'       # most files
  'custom:MIT'                 # files adapted from sway and wayfire
  'custom:GPL-2.0-only'        # files adapted from labwc https://github.com/labwc/labwc/blob/0.8.0/meson.build#L5
  'custom:GPL-3.0-only'        # files adapted from river (https://codeberg.org/river/river/src/tag/v0.3.5#licensing) and labwc-themes
  'custom:GPL-3.0-or-later'    # files adopted from niri (https://github.com/YaLTeR/niri/blob/v0.1.9/Cargo.toml#L8)
  'custom:BSD-3-Clause'        # files adapted from hyprland
  'custom:CC-BY-SA-4.0'        # wallpapers
)
depends=(
  'dash'
  'lxqt-session-git'
  # Allow to use xdg-utils under LXQt, similar to https://github.com/lxqt/lxqt-session/blob/2.0.0/CHANGELOG#L27
  # startlxqtwayland sets XDG_CURRENT_DESKTOP
  'qtxdg-tools-git'
  # For applications that need layer-shell-qt (ex: lxqt-panel)
  'layer-shell-qt'
)
#optdepends=(
#  # See upstream README.md for supported compositors
#  'labwc'
#  'wayfire'
#  'kwin-wayland'
#  'hyprland'
#  'niri'
#  'river'
#  'sway'
#)
makedepends=('git' 'cmake' 'qt6-base-dev' 'qt6-svg-dev' 'libkf6windowsystem-dev' 'lxqt-build-tools-git')
provides=("$_pkgname=$pkgver")
conflicts=("$_pkgname")
source=("git+https://github.com/lxqt/$_pkgname.git")
sha256sums=('SKIP')

pkgver() {
  cd "$srcdir/$_pkgname"
  git describe --tags --long | sed 's/-/.r/;s/-/./'
}

build() {
  cmake -B build -S "$srcdir/$_pkgname" \
    -DCMAKE_INSTALL_PREFIX=/usr
  make -j"${NCPU}" -C build
}

package() {
  make -C build DESTDIR="$pkgdir" install
  install -Dm644 $_pkgname/{COPYING.LESSER,COPYING,LICENSE.MIT,LICENSE.GPLv2,LICENSE.BSD} -t "$pkgdir"/usr/share/licenses/$pkgname
}

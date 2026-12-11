# Maintainer: isf63 <@>

_pkgname=lxqt-sudo
pkgname=$_pkgname-git
pkgver=0.git
pkgrel=1
pkgdesc="Qt front-end for sudo. Part of but not restricted to LXQt."
arch=('amd64')
url="https://lxqt-project.org"
license=('custom:LGPL-2.1-only')
depends=('sudo' 'liblxqt-git' 'libglib2.0-0t64')
makedepends=('git' 'cmake' 'qt6-base-dev' 'qt6-svg-dev' 'libkf6windowsystem-dev' 'libglib2.0-dev' 'lxqt-build-tools-git')
provides=("$_pkgname")
conflicts=("$_pkgname")
source=("git+https://github.com/lxqt/$_pkgname.git")
sha256sums=("SKIP")

pkgver() {
  cd "$srcdir/$_pkgname"
  git describe --tags --long | sed "s/-/.r/;s/-/./"
}

build() {
  mkdir -p build
  cd build
  cmake "$srcdir/$_pkgname" \
        -DCMAKE_INSTALL_PREFIX=/usr
  make -j"${NCPU}"
}

package() {
  cd build
  make DESTDIR="$pkgdir" install
}

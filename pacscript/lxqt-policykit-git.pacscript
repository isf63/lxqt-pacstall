# Maintainer: isf63 <@>

_pkgname=lxqt-policykit
pkgname=$_pkgname-git
pkgver=0.git
pkgrel=1
pkgdesc="The LXQt policykit authentication agent"
arch=('amd64')
url="https://lxqt-project.org"
license=('custom:LGPL-2.1-only')
depends=('liblxqt-git' 'libpolkit-agent-1-0' 'libpolkit-qt6-1-1')
makedepends=('git' 'cmake' 'qt6-base-dev' 'qt6-svg-dev' 'libkf6windowsystem-dev' 'libpolkit-qt6-1-dev'
             'lxqt-build-tools-git')
provides=("$_pkgname=$pkgver")
conflicts=("$_pkgname")
source=("git+https://github.com/lxqt/$_pkgname.git")
sha256sums=('SKIP')

pkgver() {
  cd "$srcdir/$_pkgname"
  git describe --tags --long | sed 's/-/.r/;s/-/./'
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

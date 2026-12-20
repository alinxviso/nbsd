# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit udev autotools git-r3

DESCRIPTION="Restore/upgrade firmware of iOS devices"
HOMEPAGE="https://libimobiledevice.org/"
EGIT_REPO_URI="https://github.com/libimobiledevice/${PN}"
KEYWORDS=""
LICENSE="LGPL-3"
SLOT="0"

DEPEND="
	app-pda/libimobiledevice
	app-pda/libirecovery
	app-pda/libplist
	app-pda/libtatsu
	virtual/libusb
"

RDEPEND="
	app-pda/usbmuxd	
	virtual/udev
"

BDEPEND="
	virtual/pkgconfig
"
src_prepare() {
	default
	eautoreconf
}

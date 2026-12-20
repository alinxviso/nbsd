# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# dependencies taken from https://github.com/libimobiledevice/libideviceactivation

EAPI=8

inherit udev git-r3 autotools

DESCRIPTION="A library and tool to handle the activation process of iOS devices"
HOMEPAGE="https://libimobiledevice.org/"
EGIT_REPO_URI="https://github.com/libimobiledevice/${PN}"

LICENSE="LGPL-2.1 GPL-3"
SLOT="0"
KEYWORDS=""

DEPEND="
	acct-user/usbmux
	>=app-pda/libimobiledevice-1.3.0:=
	>=app-pda/libplist-2.2:=
	dev-libs/libxml2
	net-misc/curl
"

RDEPEND="
	app-pda/usbmuxd
	virtual/udev
"

BDEPEND="
	dev-build/libtool
	virtual/pkgconfig
"

src_prepare() {
	default
	eautoreconf
}

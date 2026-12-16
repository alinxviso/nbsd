# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd udev git-r3 autotools

DESCRIPTION="A library and tool to handle the activation process of iOS devices"
HOMEPAGE="https://libimobiledevice.org/"
EGIT_REPO_URI="https://github.com/libimobiledevice/${PN}"
KEYWORDS=""
PROPERTIES="live"
LICENSE="LGPL-2.1 GPL-3"
SLOT="0"

DEPEND="
	acct-user/usbmux
	>=app-pda/libimobiledevice-1.3.0:=
	>=app-pda/libplist-2.2:=
	app-pda/usbmuxd
	dev-libs/libxml2"

RDEPEND="
	${DEPEND}
	virtual/udev
"

BDEPEND="
( dev-build/libtool ) || ( dev-build/slibtool )
	virtual/pkgconfig
"

src_prepare() {
	default
	eautoreconf
}

#src_configure() {
#	eautoconf
#}

#src_compile() {
#	default
#	emake
#}

#src_install() {
#	default
#	emake install
#}

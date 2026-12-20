# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools git-r3

DESCRIPTION="Library handling the communication with Apple's Tatsu Signing Server (TSS)"
HOMEPAGE="https://www.libimobiledevice.org/"
EGIT_REPO_URI="https://github.com/libimobiledevice/${PN}.git"

LICENSE="LGPL-2.1"
SLOT="0"
KEYWORDS=""

DEPEND="
	>=app-pda/libplist-2.6.0
	>=net-misc/curl-7.0
"
RDEPEND="${DEPEND}"
BDEPEND="
	dev-build/libtool 
	virtual/pkgconfig
"

src_prepare() {
	default
	eautoreconf
}

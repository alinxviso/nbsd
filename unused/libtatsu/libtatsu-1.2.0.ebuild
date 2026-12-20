# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# Dependencies taken from https://github.com/libimobiledevice/libtatsu

EAPI=8

inherit autotools

DESCRIPTION="Library handling the communication with Apple's Tatsu Signing Server (TSS)"
HOMEPAGE="https://libimobiledevice.org/"
if [[ ${PV} == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/libimobiledevice/${PN}.git"
else
	SRC_URI="https://github.com/libimobiledevice/${PN}/releases/download/${PV}/${P}.tar.bz2"
	KEYWORDS="~amd64"
fi
LICENSE="LGPL-2.1"
IUSE="static-libs"
SLOT="0"

DEPEND="
	>=app-pda/libplist-2.6.0:=
	>=net-misc/curl-7.7
"
RDEPEND="${DEPEND}"
BDEPEND="
	virtual/pkgconfig
"

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	econf $(use_enable static-libs static)
}

src_install() {
	default
	find "${ED}" -type f -name '*.la' -delete || die
}

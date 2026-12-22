# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# Dependencies taken from https://aur.archlinux.org/packages/navidrome-git
# Dependencies taken from https://www.navidrome.org/docs/installation/build-from-source

EAPI=8

inherit go-module systemd

DESCRIPTION="Navidrome is a self-hosted, open source music server and streamer"
HOMEPAGE="https://www.navidrome.org"
if [[ ${PV} == 9999 ]]; then
	inherit git-r3
	PROPERTIES="live"
	EGIT_REPO_URI="https://github.com/navidrome/${PN}"
	KEYWORDS=""
else
	SRC_URI="https://github.com/navidrome/navidrome/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
#	SRC_URI+="https://github.com/alinxviso/${PN}-vendor-tarball/releases/download/v${PV}/${P}-vendor.tar.xz	"
	KEYWORDS="~amd64"
fi
LICENSE="GPL-3"
SLOT="0"
#IUSE=""

DEPEND="acct-user/navidrome
		"
RDEPEND="${DEPEND}
media-video/ffmpeg"
BDEPEND=">=dev-lang/go-1.26
		>=net-libs/nodejs-24.1.0
		virtual/zlib
		"

# INST_DIR="/opt/navidrome"
if [[ "${PV}" == *9999* ]]; then
src_unpack() {
		git-r3_src_unpack
		go-module_live_vendor
}
fi

src_configure() {
	export GOFLAGS="${GOFLAGS} -buildvcs=false"
	emake setup
}

src_compile() {
	emake build
}

src_install() {
	dodir /opt/navidrome
	fowners navidrome:navidrome /opt/navidrome
	exeinto /opt/navidrome
	doexe navidrome
	dodir /etc/navidrome
	insinto /opt/navidrome
	doins release/linux/navidrome.toml
	dosym /opt/navidrome/navidrome.toml /etc/navidrome/navidrome.toml
	keepdir /var/lib/navidrome
	fowners -R navidrome:navidrome /var/lib/navidrome
	doinitd contrib/navidrome
	systemd_dounit contrib/navidrome.service
}

pkg_postinst() {
	elog "You may want to first edit the default configuration located"
	elog "at /etc/navidrome/navidrome.toml, or its canonical location"
	elog "at /opt/navidrome/navidrome.toml."
}

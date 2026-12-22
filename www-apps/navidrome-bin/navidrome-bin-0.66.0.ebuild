# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd

DESCRIPTION="Navidrome is a self-hosted, open source music server and streamer"
HOMEPAGE="https://www.navidrome.org https://github.com/navidrome/navidrome"
SRC_URI="
	https://raw.githubusercontent.com/navidrome/navidrome/v${PV}/release/linux/navidrome.toml -> ${P}-navidrome.toml
	https://raw.githubusercontent.com/navidrome/navidrome/v${PV}/contrib/navidrome.service -> ${P}-navidrome.service
	amd64? ( https://github.com/navidrome/navidrome/releases/download/v${PV}/navidrome_${PV}_linux_amd64.tar.gz )
	arm64? ( https://github.com/navidrome/navidrome/releases/download/v${PV}/navidrome_${PV}_linux_arm64.tar.gz )
	arm? ( https://github.com/navidrome/navidrome/releases/download/v${PV}/navidrome_${PV}_linux_armv7.tar.gz )
	"
S="${WORKDIR}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64"

DEPEND="acct-user/navidrome
		acct-group/navidrome
	"
RDEPEND="${DEPEND}
		media-video/ffmpeg
		!!www-apps/navidrome
	"

RESTRICT="strip"
QA_PREBUILT="usr/bin/navidrome"

src_prepare() {
	cat << 'EOF' > "${T}/navidrome.toml" || die
# visit 'https://www.navidrome.org/docs/usage/configuration/options' for more configuration options
EOF
	cat "${DISTDIR}/${P}-navidrome.toml" >> "${T}/navidrome.toml" || die
	default
}

src_install() {
	dobin navidrome
	dodoc README.md
	insinto /etc/navidrome
	doins "${T}"/navidrome.toml
	keepdir /var/lib/navidrome
	fowners -R navidrome:navidrome /var/lib/navidrome
	keepdir /var/log/navidrome
	fowners -R navidrome:navidrome /var/log/navidrome

	newinitd "${FILESDIR}"/navidrome.initd navidrome
	systemd_newunit "${DISTDIR}"/${P}-navidrome.service navidrome.service
}

pkg_postinst() {
	elog "You may want to first edit the default configuration located at"
	elog "/etc/navidrome/navidrome.toml, and check the 'Getting Started' document at"
	elog "https://www.navidrome.org/docs/getting-started/"
}

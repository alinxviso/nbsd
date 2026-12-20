# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# Dependencies taken from https://aur.archlinux.org/packages/plank-reloaded-git

EAPI=8

inherit gnome2-utils meson vala xdg

DESCRIPTION="A lightweight, customizable Linux dock with modern docklets and GTK support"
HOMEPAGE="https://github.com/zquestz/plank-reloaded"
if [[ ${PV} == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/zquestz/${PN}.git"
else
	SRC_URI="https://github.com/zquestz/plank-reloaded/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64"
fi
LICENSE="GPL-3"
SLOT="0"

DEPEND="
		app-accessibility/at-spi2-core
		dev-libs/glib:2
		dev-libs/libdbusmenu[gtk3]
		dev-libs/libgee:0.8=
		gnome-base/gnome-menus:3
		x11-libs/cairo
		>=x11-libs/gdk-pixbuf-2.0.1:2
		>=x11-libs/gtk+-3.0.1:3
		>=x11-libs/libwnck-31.0.1:3
		x11-libs/bamf
		x11-libs/libX11
		x11-libs/libXfixes
		x11-libs/libXi
		x11-libs/pango
		"
RDEPEND="${DEPEND}"
BDEPEND="
		$(vala_depend)
		dev-util/intltool
		gnome-base/gnome-common
		"

src_configure() {
if [[ "${PV}" != 9999 ]]; then
	local emesonargs=(
	-Dproduction-release=true
	)
fi
	meson_src_configure
}

pkg_postinst() {
	xdg_pkg_postinst
	gnome2_schemas_update
}

pkg_postrm() {
	xdg_pkg_postrm
	gnome2_schemas_update
}

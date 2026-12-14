# Copyright 2011-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

QA_PKGCONFIG_VERSION=$(ver_cut 1)

RUST_MIN_VER="1.95"
inherit cargo git-r3 systemd

DESCRIPTION="Boot and shutdown progress for systemd on the console"
HOMEPAGE="https://codeberg.org/wvhulle/bootvine"
EGIT_REPO_URI="${HOMEPAGE}.git"

LICENSE="GPL-3+"
LICENSE+="
	Apache-2.0 LGPL-2.1+ GCC-exception-2.0 MIT Unicode-3.0
	Unicode-DFS-2016 Unlicense WTFPL-2 ZLIB
"
SLOT="0"
KEYWORDS=""
IUSE="kmscon"

RDEPEND="
	sys-libs/glibc
	kmscon? ( sys-apps/kmscon )
"

src_unpack() {
	git-r3_src_unpack
	pushd "${S}/${PN}" >/dev/null || die
	cargo_live_src_unpack
	popd >/dev/null || die
}

src_configure() {
	export RUSTFLAGS="${RUSTFLAGS} -C link-arg=-static-libgcc"
	cargo_src_configure
}

src_install() {
	cargo_src_install --path "${PN}"
	systemd_install_dropin systemd-hibernate-resume.service \
			"${PN}-systemd/system-files/systemd/systemd-hibernate-resume.service.d/${PN}.conf"
	systemd_dounit "${PN}-systemd/system-files/systemd/${PN}.service"
	systemd_dounit "${PN}-systemd/system-files/systemd/${PN}-shutdown.service"
	if use kmscon; then
		systemd_install_dropin "${PN}.service" \
			"${PN}-systemd/system-files/systemd/kmscon/bootvine.service.d/kmscon.conf"
		systemd_install_dropin "${PN}-shutdown.service" \
			"${PN}-systemd/system-files/systemd/kmscon/bootvine-shutdown.service.d/kmscon.conf"
	fi
	einstalldocs
}

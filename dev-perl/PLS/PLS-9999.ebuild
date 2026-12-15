# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit perl-module git-r3

DESCRIPTION="Perl Language Server"
HOMEPAGE="https://github.com/FractalBoy/perl-language-server"
EGIT_REPO_URI="${HOMEPAGE}.git"
S="${WORKDIR}/${P}/server"

LICENSE="|| ( Artistic GPL-1+ )"
SLOT="0"

RDEPEND="
	dev-perl/Future
	dev-perl/Future-Queue
	dev-perl/IO-Async
	dev-perl/JSON-MaybeXS
	dev-perl/PPI
	dev-perl/PPR
	dev-perl/Path-Tiny
	dev-perl/Perl-Critic
	dev-perl/Perl-Tidy
	dev-perl/Pod-Markdown
	dev-perl/Struct-Dumb
	dev-perl/Types-Path-Tiny
	dev-perl/URI
"
BDEPEND="
	${RDEPEND}
	virtual/perl-ExtUtils-MakeMaker
	test? (
		virtual/perl-Test-Simple
	)
"

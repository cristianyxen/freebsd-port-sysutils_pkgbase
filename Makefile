PORTNAME=	pkgbase
DISTVERSION=	1.3
CATEGORIES=	sysutils

MAINTAINER=	cryx-ports@h3q.com
COMMENT=	FreeBSD PKGBASE upgrade tool
WWW=		https://github.com/vermaden/pkgbase

LICENSE=	BSD2CLAUSE
LICENSE_FILE=	${WRKSRC}/LICENSE

USE_GITHUB=	yes
GH_ACCOUNT=	vermaden

NO_ARCH=	yes
NO_BUILD=	yes

PLIST_FILES=	bin/pkgbase \
		share/man/man8/pkgbase.8.gz

do-install:
	${INSTALL_SCRIPT} ${WRKSRC}/pkgbase	${STAGEDIR}${PREFIX}/bin
	${INSTALL_MAN} ${WRKSRC}/pkgbase.8	${STAGEDIR}${PREFIX}/share/man/man8

.include <bsd.port.mk>

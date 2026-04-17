# mwm - Mossez Windows Manager
# See LICENSE file for copyright and license details.

include config.mk

SRC = drw.c mwm.c util.c
OBJ = ${SRC:.c=.o}

all: mwm

.c.o:
	${CC} -c ${CFLAGS} $<

${OBJ}: config.h modules.h config.mk

config.h:
	cp config.def.h $@

modules.h:
	cp modules.def.h $@

mwm: ${OBJ}
	${CC} -o $@ ${OBJ} ${LDFLAGS}

clean:
	rm -f mwm ${OBJ} mwm-${VERSION}.tar.gz

dist: clean
	mkdir -p mwm-${VERSION}
	cp -R LICENSE Makefile README.md config.def.h config.mk\
		mwm.1 drw.h util.h ${SRC} mwm-${VERSION}
	tar -cf mwm-${VERSION}.tar mwm-${VERSION}
	gzip mwm-${VERSION}.tar
	rm -rf mwm-${VERSION}

install: all
	install -D -m 755 mwm ${DESTDIR}${PREFIX}/bin/mwm
	install -D -m 755 rmw  ${DESTDIR}${PREFIX}/bin/rmw
	install -D -m 644 mwm.1 ${DESTDIR}${MANPREFIX}/man1/mwm.1
	sed -i 's/VERSION/${VERSION}/g' ${DESTDIR}${MANPREFIX}/man1/mwm.1

uninstall:
	rm -f ${DESTDIR}${PREFIX}/bin/mwm\
		${DESTDIR}${MANPREFIX}/man1/mwm.1
	rm -f ${DESTDIR}${PREFIX}/bin/rmw

.PHONY: all clean dist install uninstall

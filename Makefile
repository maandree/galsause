.POSIX:

CONFIGFILE = config.mk
include $(CONFIGFILE)

OBJ =\
	galsause.o

HDR =

all: galsause
$(OBJ): $(HDR)

.c.o:
	$(CC) -c -o $@ $< $(CFLAGS) $(CPPFLAGS) $(CFLAGS_GTK2) -D'ALSAUSE_PATH="$(ALSAUSE_PATH)"'

galsause: $(OBJ)
	$(CC) -o $@ $(OBJ) $(LDFLAGS) $(LDFLAGS_GTK2)

install: galsause
	mkdir -p -- "$(DESTDIR)$(PREFIX)/bin"
	mkdir -p -- "$(DESTDIR)$(MANPREFIX)/man1/"
	cp -- galsause "$(DESTDIR)$(PREFIX)/bin/"
	cp -- galsause.1 "$(DESTDIR)$(MANPREFIX)/man1/"

uninstall:
	-rm -f -- "$(DESTDIR)$(PREFIX)/bin/galsause"
	-rm -f -- "$(DESTDIR)$(MANPREFIX)/man1/galsause.1"

clean:
	-rm -f -- *.o *.a *.lo *.su *.so *.so.* *.gch *.gcov *.gcno *.gcda
	-rm -f -- galsause

.SUFFIXES:
.SUFFIXES: .o .c

.PHONY: all install uninstall clean

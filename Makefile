DEST := $(HOME)/.local
BINDIR := $(DEST)/bin

.PHONY: all install uninstall

all:
	install -d $(BINDIR)

bash:
	install -m 755 src/worker $(BINDIR)/

python:
	install -m 755 src/worker.py $(BINDIR)/

uninstall:
	rm -f $(BINDIR)/worker.sh
	rm -f $(BINDIR)/worker.py



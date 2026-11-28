BIN     := $(abspath ../../bin/dynaskin)
LSDYNA  := $(shell command -v lsd-smp-13-1-0)
LSPP    := $(shell command -v lspp-4-10-5-mesa)
MAINKEY := main.k
RESKEY  := result.k
SRCKEY  := source.k
DUMPKEY := source.set.k
TARKEY  := target.k
CC      := --radius=2 --lcidf=1 --yes

ifeq ($(LSDYNA),)
    $(error LSDYNA not found)
endif

run: $(MAINKEY) $(RESKEY)
	$(LSDYNA) I=$<

$(RESKEY): $(SRCKEY) $(DUMPKEY) $(TARKEY)
	$(BIN) $(CC) --out=$@ $^

plot:
	$(LSPP) d3plot

clean:
	$(RM) adptmp bg_switch dyna.lsda d3* kill_by_pid mes* status.out

veryclean: clean
	$(RM) $(RESKEY)

.PHONY: clean veryclean

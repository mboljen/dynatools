BIN := $(abspath ../../bin/dynastack)
CC  := --yes

TARGETS = plate-out.k cube-out.k sheet-out.k

run: $(TARGETS)

$(TARGETS): %-out.k: %.k
	$(BIN) $(CC) --stack $(addsuffix .rc, $(basename $<)) --out $@ $<

clean:
	$(RM) $(TARGETS)

.PHONY: clean

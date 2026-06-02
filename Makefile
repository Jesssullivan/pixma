# Makefile for the leecher1337/pixma firmware tools (jesssullivan fork).
# Added for printstack canon-tool R3 (TIN-1698) so the decrypt pipeline is
# reproducible. See printstack docs/research/canon-tool-firmware-sourcing.md.
#
#   make            # build pixma_decrypt, pixma_unpack, dec_sdata
#   make decrypt    # just the firmware decrypter
#
# Pipeline (per readme.txt):
#   ./pixma_decrypt <PID>V<ver>AN.bin decoded.asc
#   grep -v -e '^SF' decoded.asc | srec_cat -o decoded.bin -binary   # needs srecord
#   ./pixma_unpack decoded.bin firmware.bin

CC      ?= cc
CFLAGS  ?= -O2 -Wall

BINS = pixma_decrypt pixma_unpack dec_sdata

.PHONY: all clean decrypt
all: $(BINS)

decrypt: pixma_decrypt pixma_unpack

pixma_decrypt: pixma_decrypt.c
	$(CC) $(CFLAGS) -o $@ $<

pixma_unpack: pixma_unpack.c
	$(CC) $(CFLAGS) -o $@ $<

dec_sdata: dec_sdata.c
	$(CC) $(CFLAGS) -o $@ $<

clean:
	rm -f $(BINS)

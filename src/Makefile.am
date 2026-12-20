AM_CFLAGS = $(WARN_CFLAGS)

FPING_CORE_FILES = fping.c flags.c output.c stats.c seqmap.c socket4.c fping.h flags.h options.h output.h stats.h seqmap.h optparse.c optparse.h
if IPV6
FPING_CORE_FILES += socket6.c
endif

BUILT_SOURCES = config.h
sbin_PROGRAMS = fping
fping_SOURCES = main.c $(FPING_CORE_FILES)

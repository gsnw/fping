AM_CFLAGS = $(WARN_CFLAGS)
AM_CPPFLAGS = -I$(top_srcdir)/src -I$(top_builddir)/src

FPING_CORE_FILES = \
	../src/fping.c \
	../src/flags.c \
	../src/output.c \
	../src/stats.c \
	../src/seqmap.c \
	../src/socket4.c \
	../src/optparse.c

if IPV6
FPING_CORE_FILES += ../src/socket6.c
endif

noinst_HEADERS = greatest.h
check_PROGRAMS = output_test socket4_test fping_test stats_test
TESTS = $(check_PROGRAMS)
output_test_SOURCES = output_test.c $(FPING_CORE_FILES)
socket4_test_SOURCES = socket4_test.c $(FPING_CORE_FILES)
fping_test_SOURCES = fping_test.c $(FPING_CORE_FILES)
stats_test_SOURCES = stats_test.c $(FPING_CORE_FILES)
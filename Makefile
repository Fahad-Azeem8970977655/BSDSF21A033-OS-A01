# Makefile - builds multifile, static lib, dynamic lib, and install
CC = gcc
CFLAGS = -Iinclude -Wall -g
SRC = $(wildcard src/*.c)
SRCS_UTIL = $(filter-out src/main.c,$(SRC))

OBJDIR = obj
BINDIR = bin
LIBDIR = lib
MANDIR = man/man1

# normal object files (for static library)
OBJS = $(patsubst src/%.c,$(OBJDIR)/%.o,$(SRCS_UTIL))

# PIC objects for shared library
PIC_OBJS = $(patsubst src/%.c,$(OBJDIR)/pic_%.o,$(SRCS_UTIL))

# Executables / libs
PLAIN_CLIENT = $(BINDIR)/client
STATIC_LIB = $(LIBDIR)/libmyutils.a
STATIC_CLIENT = $(BINDIR)/client_static
DYNAMIC_LIB = $(LIBDIR)/libmyutils.so
DYNAMIC_CLIENT = $(BINDIR)/client_dynamic

.PHONY: all multifile static dynamic clean distclean install run run_static run_dynamic

all: multifile

# build directories
$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

$(LIBDIR):
	mkdir -p $(LIBDIR)

# rules
# normal object (non-main)
$(OBJDIR)/%.o: src/%.c | $(OBJDIR)
	$(CC) $(CFLAGS) -c $< -o $@

# PIC object for shared lib
$(OBJDIR)/pic_%.o: src/%.c | $(OBJDIR)
	$(CC) $(CFLAGS) -fPIC -c $< -o $@

# MULTIFILE: compile everything together (simple baseline)
multifile: | $(BINDIR)
	$(CC) $(CFLAGS) $(SRC) -o $(PLAIN_CLIENT)

# STATIC LIB and client
$(STATIC_LIB): $(OBJS) | $(LIBDIR)
	ar rcs $(STATIC_LIB) $(OBJS)

$(STATIC_CLIENT): src/main.c $(STATIC_LIB) | $(BINDIR)
	$(CC) $(CFLAGS) src/main.c -L$(LIBDIR) -lmyutils -o $(STATIC_CLIENT)

# DYNAMIC LIB and client
$(DYNAMIC_LIB): $(PIC_OBJS) | $(LIBDIR)
	$(CC) -shared -o $(DYNAMIC_LIB) $(PIC_OBJS)

$(DYNAMIC_CLIENT): src/main.c $(DYNAMIC_LIB) | $(BINDIR)
	$(CC) $(CFLAGS) src/main.c -L$(LIBDIR) -lmyutils -o $(DYNAMIC_CLIENT)

# convenience builds
static: $(STATIC_LIB) $(STATIC_CLIENT)
dynamic: $(DYNAMIC_LIB) $(DYNAMIC_CLIENT)

# run targets
run: $(PLAIN_CLIENT)
	./$(PLAIN_CLIENT)

run_static: $(STATIC_CLIENT)
	./$(STATIC_CLIENT)

run_dynamic: $(DYNAMIC_CLIENT)
	LD_LIBRARY_PATH=$(PWD)/$(LIBDIR):$$LD_LIBRARY_PATH ./$(DYNAMIC_CLIENT)

# install target (copies static client & man page into system)
PREFIX = /usr/local
BINDIR_SYS = $(PREFIX)/bin
MANDIR_SYS = $(PREFIX)/share/man/man1

install: static
	install -d $(BINDIR_SYS)
	install -m 755 $(STATIC_CLIENT) $(BINDIR_SYS)/client
	install -d $(MANDIR_SYS)
	install -m 644 man/man1/client.1 $(MANDIR_SYS)/client.1

uninstall:
	rm -f $(BINDIR_SYS)/client
	rm -f $(MANDIR_SYS)/client.1

clean:
	rm -f $(OBJDIR)/*.o $(OBJDIR)/pic_*.o
	rm -f $(PLAIN_CLIENT) $(STATIC_CLIENT) $(DYNAMIC_CLIENT)
	rm -f $(LIBDIR)/*.a $(LIBDIR)/*.so

distclean: clean
	rm -rf $(OBJDIR) $(BINDIR) $(LIBDIR)



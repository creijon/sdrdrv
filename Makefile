# sdrdrv, the ps2sdk's remote driver for libsd, with one line changed (README.md): the IOP module
# sdrdrv.irx. Built out of tree, in $(BUILD_ROOT)/deps/sdrdrv, with the installed ps2sdk's headers
# and its rules for a module built outside its own tree.

PS2DEV ?= /usr/local/ps2dev
PS2SDK ?= $(PS2DEV)/ps2sdk
export PATH := $(PS2SDK)/bin:$(PS2DEV)/ee/bin:$(PS2DEV)/iop/bin:$(PATH)

BUILD_ROOT ?= $(abspath $(CURDIR)/../../../build/endgame)
BUILD := $(BUILD_ROOT)/deps/sdrdrv

IOP_BIN := $(BUILD)/sdrdrv.irx
IOP_OBJS_DIR := $(BUILD)/iop/
IOP_SRC_DIR := src/
IOP_INC_DIR := include/
IOP_INCS := -I$(IOP_SRC_DIR) -I$(IOP_INC_DIR)
IOP_OBJS := sdd_main.o sdd_com.o sdd_cb.o imports.o exports.o

all: $(IOP_BIN)

include $(PS2SDK)/samples/Makefile.pref
include $(PS2SDK)/samples/Makefile.iopglobal

$(IOP_OBJS): $(wildcard src/*.h include/*.h) Makefile

clean:
	rm -rf $(BUILD)

.PHONY: all clean

ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
KERNEL_SRC ?= $(ROOT)/../Nezuko-Kernel-15R
KERNEL_OUT ?= $(ROOT)/../Nezuko/out/sm8850-native/config-vendor-test
ARCH ?= arm64
LLVM ?= 1
JOBS ?= 4
KBUILD_GENDWARFKSYMS_STABLE ?= 1

.PHONY: all modules clean
all: modules
modules clean:
	$(MAKE) -C "$(KERNEL_SRC)" O="$(abspath $(KERNEL_OUT))" \
		ARCH="$(ARCH)" LLVM="$(LLVM)" KCFLAGS=-Wno-error \
		KBUILD_GENDWARFKSYMS_STABLE="$(KBUILD_GENDWARFKSYMS_STABLE)" \
		M="$(ROOT)" -j"$(JOBS)" $@

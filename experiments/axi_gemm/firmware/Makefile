NEORV32_HOME ?= ../neorv32
RISCV_PREFIX ?= riscv64-unknown-elf-
MARCH ?= rv32im_zicsr_zifencei
MABI ?= ilp32
EFFORT ?= -O2

SIM_UART ?= 0
ROM_KIB ?= 16
RAM_KIB ?= 8
USER_FLAGS += -Wl,--defsym,__neorv32_rom_size=$(ROM_KIB)k,--defsym,__neorv32_ram_size=$(RAM_KIB)k
ifeq ($(SIM_UART),1)
USER_FLAGS += -DUART0_SIM_MODE
endif

ifdef VWW_BLOCKS
USER_FLAGS += -DVWW_BLOCKS=$(VWW_BLOCKS)
ifeq ($(VWW_CFU),1)
USER_FLAGS += -DVWW_CFU
endif
ifdef VWW_WEIGHT_REUSE
USER_FLAGS += -DVWW_WEIGHT_REUSE=$(VWW_WEIGHT_REUSE) -DVWW_ACTIVE_PIXELS=$(VWW_ACTIVE_PIXELS)
endif
ifneq ($(filter grouped profile,$(VWW_PHASE_MODE)),)
USER_FLAGS += -DVWW_GROUP_ACCUMULATORS
endif
ifeq ($(VWW_PHASE_MODE),profile)
USER_FLAGS += -DVWW_PROFILE_PHASES
endif
endif

include $(NEORV32_HOME)/sw/common/common.mk

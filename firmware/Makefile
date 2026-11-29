NEORV32_HOME ?= ../neorv32
RISCV_PREFIX ?= riscv64-unknown-elf-
MARCH ?= rv32imc_zicsr_zifencei
MABI ?= ilp32
EFFORT ?= -O2

SIM_UART ?= 0
ROM_KIB ?= 256
RAM_KIB ?= 256
USER_FLAGS += -Wl,--defsym,__neorv32_rom_size=$(ROM_KIB)k,--defsym,__neorv32_ram_size=$(RAM_KIB)k
ifeq ($(SIM_UART),1)
USER_FLAGS += -DUART0_SIM_MODE
endif

include $(NEORV32_HOME)/sw/common/common.mk

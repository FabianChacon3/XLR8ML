ENTRY(_start)
SECTIONS {
    . = __text_base;
    .text : {
        KEEP(*(.text.start))
        *(.text*)
        *(.rodata*)
    }
    . = __data_base;
    .bss (NOLOAD) : {
        *(.bss*)
        *(COMMON)
    }
    /DISCARD/ : { *(.comment*) *(.note*) *(.eh_frame*) }
}
ASSERT(SIZEOF(.text) <= 4096, "Program exceeds the common code limit")
ASSERT(SIZEOF(.bss) <= 4096, "Buffers exceed the common data limit")


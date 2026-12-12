ENTRY(_start)
PHDRS {
text PT_LOAD FLAGS(5);
dump PT_LOAD FLAGS(6);
r0 PT_LOAD FLAGS(4);
r1 PT_LOAD FLAGS(4);
r2 PT_LOAD FLAGS(6);
r3 PT_LOAD FLAGS(6);
r4 PT_LOAD FLAGS(4);
r5 PT_LOAD FLAGS(6);
}
SECTIONS {
. = 0x10000; .text.protocol : { *(.text.protocol) } :text
. = 0x80000; .text.return : { *(.text.return) } :text
.text.start : { *(.text.start) } :text
. = 1048576; .data.r0 : { *(.data.r0) } :r0
. = 2097152; .data.r1 : { *(.data.r1) } :r1
. = 3145728; .data.r2 : { *(.data.r2) } :r2
. = 4194304; .data.r3 : { *(.data.r3) } :r3
. = 5242880; .data.r4 : { *(.data.r4) } :r4
. = 6291456; .data.r5 : { *(.data.r5) } :r5
. = 0x700000; .data.dump : { *(.data.dump) } :dump
}

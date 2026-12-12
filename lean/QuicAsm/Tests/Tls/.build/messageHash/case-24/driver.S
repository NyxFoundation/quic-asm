.option norvc
.option norelax
.section .text.return, "ax", @progbits
sd x0, 0(gp)
sd x1, 8(gp)
sd x2, 16(gp)
sd x3, 24(gp)
sd x4, 32(gp)
sd x5, 40(gp)
sd x6, 48(gp)
sd x7, 56(gp)
sd x8, 64(gp)
sd x9, 72(gp)
sd x10, 80(gp)
sd x11, 88(gp)
sd x12, 96(gp)
sd x13, 104(gp)
sd x14, 112(gp)
sd x15, 120(gp)
sd x16, 128(gp)
sd x17, 136(gp)
sd x18, 144(gp)
sd x19, 152(gp)
sd x20, 160(gp)
sd x21, 168(gp)
sd x22, 176(gp)
sd x23, 184(gp)
sd x24, 192(gp)
sd x25, 200(gp)
sd x26, 208(gp)
sd x27, 216(gp)
sd x28, 224(gp)
sd x29, 232(gp)
sd x30, 240(gp)
sd x31, 248(gp)
li a0, 1
li a1, 7340032
li a2, 256
li a7, 64
ecall
li a0, 1
li a1, 1048576
li a2, 4112
li a7, 64
ecall
li a0, 1
li a1, 2097152
li a2, 16
li a7, 64
ecall
li a0, 1
li a1, 3145728
li a2, 69
li a7, 64
ecall
li a0, 1
li a1, 4194304
li a2, 1569
li a7, 64
ecall
li a0, 1
li a1, 5242880
li a2, 784
li a7, 64
ecall
li a0, 1
li a1, 6291456
li a2, 1040
li a7, 64
ecall
li a0, 0
li a7, 93
ecall
.section .text.start, "ax", @progbits
.global _start
_start:
li x1, 524288
li x2, 6292480
li x3, 7340032
li x4, 9336704974301097220
li x5, 9336704974301097221
li x6, 9336704974301097222
li x7, 9336704974301097223
li x8, 9336704974301097224
li x9, 9336704974301097225
li x10, 18446744073709551608
li x11, 9336704974301097227
li x12, 9336704974301097228
li x13, 9336704974301097229
li x14, 9336704974301097230
li x15, 9336704974301097231
li x16, 9336704974301097232
li x17, 9336704974301097233
li x18, 9336704974301097234
li x19, 9336704974301097235
li x20, 9336704974301097236
li x21, 9336704974301097237
li x22, 9336704974301097238
li x23, 9336704974301097239
li x24, 9336704974301097240
li x25, 9336704974301097241
li x26, 9336704974301097242
li x27, 9336704974301097243
li x28, 9336704974301097244
li x29, 9336704974301097245
li x30, 9336704974301097246
li x31, 9336704974301097247
jal x0, protocol_entry
.section .data.r0, "a", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/messageHash/case-24/before.bin", 256, 4112
.section .data.r1, "a", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/messageHash/case-24/before.bin", 4368, 16
.section .data.r2, "aw", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/messageHash/case-24/before.bin", 4384, 69
.section .data.r3, "aw", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/messageHash/case-24/before.bin", 4453, 1569
.section .data.r4, "a", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/messageHash/case-24/before.bin", 6022, 784
.section .data.r5, "aw", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/messageHash/case-24/before.bin", 6806, 1040
.section .data.dump, "aw", @progbits
.zero 256

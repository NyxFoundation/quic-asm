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
li a2, 26
li a7, 64
ecall
li a0, 1
li a1, 2097152
li a2, 20
li a7, 64
ecall
li a0, 1
li a1, 3145728
li a2, 549
li a7, 64
ecall
li a0, 1
li a1, 4194304
li a2, 16929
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
li x4, 9336704974301150212
li x5, 9336704974301150213
li x6, 9336704974301150214
li x7, 9336704974301150215
li x8, 9336704974301150216
li x9, 9336704974301150217
li x10, 5242888
li x11, 9336704974301150219
li x12, 9336704974301150220
li x13, 9336704974301150221
li x14, 9336704974301150222
li x15, 9336704974301150223
li x16, 9336704974301150224
li x17, 9336704974301150225
li x18, 9336704974301150226
li x19, 9336704974301150227
li x20, 9336704974301150228
li x21, 9336704974301150229
li x22, 9336704974301150230
li x23, 9336704974301150231
li x24, 9336704974301150232
li x25, 9336704974301150233
li x26, 9336704974301150234
li x27, 9336704974301150235
li x28, 9336704974301150236
li x29, 9336704974301150237
li x30, 9336704974301150238
li x31, 9336704974301150239
jal x0, protocol_entry
.section .data.r0, "a", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-852/before.bin", 256, 26
.section .data.r1, "a", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-852/before.bin", 282, 20
.section .data.r2, "aw", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-852/before.bin", 302, 549
.section .data.r3, "aw", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-852/before.bin", 851, 16929
.section .data.r4, "a", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-852/before.bin", 17780, 784
.section .data.r5, "aw", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-852/before.bin", 18564, 1040
.section .data.dump, "aw", @progbits
.zero 256

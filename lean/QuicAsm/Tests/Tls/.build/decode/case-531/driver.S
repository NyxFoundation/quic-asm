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
li a2, 41
li a7, 64
ecall
li a0, 1
li a1, 2097152
li a2, 19
li a7, 64
ecall
li a0, 1
li a1, 3145728
li a2, 548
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
li x4, 9336704974301129668
li x5, 9336704974301129669
li x6, 9336704974301129670
li x7, 9336704974301129671
li x8, 9336704974301129672
li x9, 9336704974301129673
li x10, 5242888
li x11, 9336704974301129675
li x12, 9336704974301129676
li x13, 9336704974301129677
li x14, 9336704974301129678
li x15, 9336704974301129679
li x16, 9336704974301129680
li x17, 9336704974301129681
li x18, 9336704974301129682
li x19, 9336704974301129683
li x20, 9336704974301129684
li x21, 9336704974301129685
li x22, 9336704974301129686
li x23, 9336704974301129687
li x24, 9336704974301129688
li x25, 9336704974301129689
li x26, 9336704974301129690
li x27, 9336704974301129691
li x28, 9336704974301129692
li x29, 9336704974301129693
li x30, 9336704974301129694
li x31, 9336704974301129695
jal x0, protocol_entry
.section .data.r0, "a", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-531/before.bin", 256, 41
.section .data.r1, "a", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-531/before.bin", 297, 19
.section .data.r2, "aw", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-531/before.bin", 316, 548
.section .data.r3, "aw", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-531/before.bin", 864, 16929
.section .data.r4, "a", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-531/before.bin", 17793, 784
.section .data.r5, "aw", @progbits
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/decode/case-531/before.bin", 18577, 1040
.section .data.dump, "aw", @progbits
.zero 256

.option norvc
.option norelax
.section .text.protocol, "ax", @progbits
.balign 4
.global protocol_entry
.type protocol_entry, @function
protocol_entry:
  andi x5, x10, 7
  beq x5, x0, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  addi x7, x0, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 56
  beq x7, x0, . + 92
  addi x5, x0, -1
  sub x5, x5, x10
  addi x6, x7, -1
  bgeu x5, x6, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  jal x0, . + 4
  ld x11, 8(x10)
  ld x12, 16(x10)
  addi x7, x0, 1
  bgeu x12, x7, . + 72
  addi x10, x0, 2
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  addi x7, x0, 3
  bgeu x7, x12, . + 72
  addi x10, x0, 2
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  slli x5, x12, 3
  addi x7, x0, 1
  sll x7, x7, x5
  bltu x11, x7, . + 72
  addi x10, x0, 2
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  ld x7, 24(x10)
  bgeu x11, x7, . + 72
  addi x10, x0, 2
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  ld x7, 48(x10)
  bgeu x7, x11, . + 72
  addi x10, x0, 9
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  add x15, x11, x12
  ld x7, 40(x10)
  bgeu x7, x15, . + 72
  addi x10, x0, 5
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  addi x7, x0, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 0
  slli x7, x7, 8
  ori x7, x7, 0
  bgeu x2, x7, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  andi x5, x2, 15
  beq x5, x0, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  addi x28, x10, 0
  addi x29, x0, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 56
  beq x29, x0, . + 92
  addi x5, x0, -1
  sub x5, x5, x28
  addi x6, x29, -1
  bgeu x5, x6, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  jal x0, . + 4
  ld x28, 0(x10)
  ld x29, 8(x10)
  beq x29, x0, . + 92
  addi x5, x0, -1
  sub x5, x5, x28
  addi x6, x29, -1
  bgeu x5, x6, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  jal x0, . + 4
  ld x28, 32(x10)
  addi x29, x15, 0
  beq x29, x0, . + 92
  addi x5, x0, -1
  sub x5, x5, x28
  addi x6, x29, -1
  bgeu x5, x6, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  jal x0, . + 4
  addi x28, x10, 0
  addi x29, x0, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 56
  ld x30, 0(x10)
  ld x31, 8(x10)
  beq x29, x0, . + 176
  beq x31, x0, . + 168
  bgeu x28, x30, . + 84
  sub x5, x30, x28
  bgeu x5, x29, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  jal x0, . + 80
  sub x5, x28, x30
  bgeu x5, x31, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  jal x0, . + 4
  jal x0, . + 4
  addi x28, x10, 0
  addi x29, x0, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 0
  slli x29, x29, 8
  ori x29, x29, 56
  ld x30, 32(x10)
  addi x31, x15, 0
  beq x29, x0, . + 176
  beq x31, x0, . + 168
  bgeu x28, x30, . + 84
  sub x5, x30, x28
  bgeu x5, x29, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  jal x0, . + 80
  sub x5, x28, x30
  bgeu x5, x31, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  jal x0, . + 4
  jal x0, . + 4
  ld x28, 0(x10)
  ld x29, 8(x10)
  ld x30, 32(x10)
  addi x31, x15, 0
  beq x29, x0, . + 176
  beq x31, x0, . + 168
  bgeu x28, x30, . + 84
  sub x5, x30, x28
  bgeu x5, x29, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  jal x0, . + 80
  sub x5, x28, x30
  bgeu x5, x31, . + 72
  addi x10, x0, 4
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
  jal x0, . + 4
  jal x0, . + 4
  jal x0, . + 4
  ld x13, 32(x10)
  ld x14, 0(x10)
  addi x15, x12, 0
  beq x15, x0, . + 28
  addi x15, x15, -1
  slli x6, x15, 3
  srl x7, x11, x6
  sb x7, 0(x13)
  addi x13, x13, 1
  jal x0, . + -24
  addi x5, x13, 0
  addi x6, x14, 0
  addi x7, x11, 0
  beq x7, x0, . + 28
  lbu x28, 0(x6)
  sb x28, 0(x5)
  addi x5, x5, 1
  addi x6, x6, 1
  addi x7, x7, -1
  jal x0, . + -24
  addi x10, x0, 0
  addi x5, x0, 0
  addi x6, x0, 0
  addi x7, x0, 0
  addi x11, x0, 0
  addi x12, x0, 0
  addi x13, x0, 0
  addi x14, x0, 0
  addi x15, x0, 0
  addi x16, x0, 0
  addi x17, x0, 0
  addi x28, x0, 0
  addi x29, x0, 0
  addi x30, x0, 0
  addi x31, x0, 0
  jalr x0, 0(x1)
.size protocol_entry, . - protocol_entry

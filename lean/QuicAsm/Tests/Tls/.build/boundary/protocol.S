.option norvc
.option norelax
.section .text.protocol, "ax", @progbits
.balign 4
.global protocol_entry
.type protocol_entry, @function
protocol_entry:
  beq x10, x0, . + 72
  addi x10, x0, 3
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
  addi x7, x0, 24
  bne x11, x7, . + 72
  addi x10, x0, 3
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

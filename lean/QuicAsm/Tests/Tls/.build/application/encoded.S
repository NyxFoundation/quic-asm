.option norvc
.section .text.protocol, "ax", @progbits
.balign 4
.global protocol_entry
protocol_entry:
.incbin "/home/shouki/orca/workspaces/quic-asm-staging/lean/QuicAsm/Tests/Tls/.build/application/encoded.bin"

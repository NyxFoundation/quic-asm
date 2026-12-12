import CodecAsm.Asm.Crypto.Quic.Common

namespace QuicAsm.Asm.Crypto.Quic
open _root_.CodecAsm.Rv64 _root_.CodecAsm.Asm.Crypto.Util

/-- x11=IV, x12=PN, x13=out, prevalidated. No secret-dependent addressing.
The first four bytes are unchanged; all eight PN bytes are used. -/
def nonceBody : SAsm.Stmt := block <|
  (List.range 4).flatMap (fun i => [.LBU .x5 .x11 (imm i), .SB .x13 .x5 (imm i)]) ++
  (List.range 8).flatMap (fun i => [.LBU .x5 .x11 (imm (4+i)),
    .SRLI .x6 .x12 (BitVec.ofNat 6 (8*(7-i))), .XOR .x5 .x5 .x6, .SB .x13 .x5 (imm (4+i))])

/-- Descriptor: IV pointer, full PN, output pointer, output CodecAsm.Asm.Crypto.Util.capacity. 32 bytes.
Status 2 number, 4 ranges/alignment/overlap, 5 CodecAsm.Asm.Crypto.Util.capacity. No stack/workspace. -/
def nonce : SAsm.Stmt := CodecAsm.Asm.sequence [CodecAsm.Asm.Crypto.Quic.descriptor 32,
  block [.LD .x12 .x10 8, .SRLI .x5 .x12 62], CodecAsm.Asm.Crypto.Util.reject (.ne .x5 .x0) 2,
  block [.LD .x13 .x10 24], CodecAsm.Asm.Crypto.Util.capacity .x13 12,
  CodecAsm.Asm.Crypto.Quic.spans 32 0 [CodecAsm.Asm.Crypto.Quic.fixed 0 12, CodecAsm.Asm.Crypto.Quic.fixed 16 12],
  block [.LD .x11 .x10 0, .LD .x13 .x10 16], nonceBody, finish 0]

/-- x11=expected in 0..2^62, x12=truncated, x13=PN bytes 1..4.
Returns candidate in x14; x5..x7 scratch. Arithmetic stays below 2^63.
The final candidate MUST be range-checked before use. -/
def reconstructBody : SAsm.Stmt := CodecAsm.Asm.sequence [
  block [.SLLI .x5 .x13 3, .ADDI .x6 .x0 1, .SLL .x6 .x6 .x5,
    .ADDI .x7 .x6 (-1), .XORI .x7 .x7 (-1), .AND .x14 .x11 .x7,
    .OR .x14 .x14 .x12, .SRLI .x7 .x6 1, .ADD .x5 .x14 .x7],
  .ite (.geu .x11 .x5) (CodecAsm.Asm.sequence [
    block (load .x5 (2^62) ++ [.SUB .x5 .x5 .x6]),
    .ite (.ltu .x14 .x5) (block [.ADD .x14 .x14 .x6]) empty])
    (CodecAsm.Asm.sequence [block [.ADD .x5 .x11 .x7],
      .ite (.ltu .x5 .x14) (.ite (.geu .x14 .x6)
        (block [.SUB .x14 .x14 .x6]) empty) empty])]

/-- Descriptor: expected, truncated, byte count, output pointer, CodecAsm.Asm.Crypto.Util.capacity.
Output is LE64 PN. expected=2^62 is legal metadata, but result must be <2^62. -/
def reconstruct : SAsm.Stmt := CodecAsm.Asm.sequence [CodecAsm.Asm.Crypto.Quic.descriptor 40,
  block (load .x7 (2^62) ++ [.LD .x11 .x10 0]), CodecAsm.Asm.Crypto.Util.reject (.ltu .x7 .x11) 2,
  block [.LD .x12 .x10 8, .LD .x13 .x10 16, .ADDI .x7 .x0 1],
  CodecAsm.Asm.Crypto.Util.reject (.ltu .x13 .x7) 2, block [.ADDI .x7 .x0 4], CodecAsm.Asm.Crypto.Util.reject (.ltu .x7 .x13) 2,
  block [.SLLI .x5 .x13 3, .SRL .x5 .x12 .x5], CodecAsm.Asm.Crypto.Util.reject (.ne .x5 .x0) 2,
  block [.LD .x15 .x10 32], CodecAsm.Asm.Crypto.Util.capacity .x15 8, CodecAsm.Asm.Crypto.Quic.spans 40 0 [CodecAsm.Asm.Crypto.Quic.fixed 24 8],
  reconstructBody, block [.SRLI .x5 .x14 62], CodecAsm.Asm.Crypto.Util.reject (.ne .x5 .x0) 2,
  block [.LD .x15 .x10 24], CodecAsm.Asm.Crypto.Quic.storeLE .x15 .x14 0, finish 0]

end QuicAsm.Asm.Crypto.Quic

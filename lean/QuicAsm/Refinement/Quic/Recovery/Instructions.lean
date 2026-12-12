import QuicAsm.Asm.Quic.Recovery.Send
import CodecAsm.Rv64.Execution
import CodecAsm.Refinement.Registers
import QuicAsm.Refinement.Quic.Recovery.Invariants

namespace QuicAsm.Refinement.Quic.Recovery
open _root_.CodecAsm.Rv64

def carryPost (s : CodecAsm.Rv64.State) : CodecAsm.Rv64.State :=
  let sum := s.getReg .x5 + s.getReg .x6
  let t := (s.setReg .x28 sum).advance
  (t.setReg .x29 (if sum < s.getReg .x5 then 1 else 0)).advance

/-- Exact execution of the ADD/SLTU fragment used for amplification carries.
No synthetic opcode or pure Spec evaluator participates in execution. -/
theorem execute_carry (s : CodecAsm.Rv64.State) :
    execSequence QuicAsm.Asm.Quic.Recovery.carryInstructions s = .ok (carryPost s) := by
  simp [QuicAsm.Asm.Quic.Recovery.carryInstructions, execSequence, execInstr, writeReg, carryPost,
    bind, Except.bind, LeanAsm.Rv64.State.advance, LeanAsm.Rv64.State.getReg, LeanAsm.Rv64.State.setReg, LeanAsm.Rv64.Reg.toNat]
  rfl

theorem carry_is_overflow (a b : Word) :
    a+b < a ↔ 2^64 ≤ a.toNat+b.toNat := by
  change (a+b).toNat < a.toNat ↔ _
  rw [BitVec.toNat_add]
  have ha := a.isLt
  have hb := b.isLt
  omega

theorem carry_reconstructs_sum (a b : Word) :
    (if a+b < a then 1 else 0)*2^64 + (a+b).toNat = a.toNat+b.toNat := by
  simp only [carry_is_overflow, BitVec.toNat_add]
  have ha := a.isLt
  have hb := b.isLt
  split <;> omega

theorem carry_preserves_memory (s : CodecAsm.Rv64.State) :
    (carryPost s).memory = s.memory := by
  rfl

/-- Infix membership connects the proved fragment to an actual emitted leaf.
It is deliberately not presented as refinement of the full recovery transition. -/
theorem carry_occurs_in_amplification :
    QuicAsm.Asm.Quic.Recovery.carryInstructions <:+:
      (QuicAsm.Asm.Quic.Recovery.ampTest (QuicAsm.Asm.Quic.Recovery.e 5) (QuicAsm.Asm.Quic.Recovery.done 7)).flatten := by
  decide

end QuicAsm.Refinement.Quic.Recovery

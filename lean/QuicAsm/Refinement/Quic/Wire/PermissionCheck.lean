import QuicAsm.Refinement.Quic.Wire.PermissionCode
import QuicAsm.Spec.Quic.Wire.Frame
import CodecAsm.Rv64.Execution

namespace QuicAsm.Refinement.Quic.Wire
open _root_.CodecAsm.Rv64

def permissionCheck (tag level role : Nat) : Bool := Id.run do
  let initial : State := {pc := 0x10000, memory := ⟨#[]⟩}
  let initial := (((initial.setReg .x1 0x80000).setReg .x10 (BitVec.ofNat 64 tag)).setReg
    .x11 (BitVec.ofNat 64 level)).setReg .x12 (BitVec.ofNat 64 role)
  let .ok done := runLoop ⟨0x10000,permissionCode⟩ 0x80000 500 initial 0 | return false
  let lev := if level == 0 then QuicAsm.Spec.Quic.Wire.Level.initial else
    if level == 1 then .handshake else if level == 2 then .zeroRtt else .oneRtt
  let yes := QuicAsm.Spec.Quic.Wire.permitted tag lev (role == 1)
  return done.state.getReg .x10 == (if yes then 0 else 9) &&
    done.state.getReg .x11 == (if yes && QuicAsm.Spec.Quic.Wire.ackEliciting tag then 1 else 0) &&
    done.state.getReg .x12 == (if yes && QuicAsm.Spec.Quic.Wire.countsInFlight tag then 1 else 0) &&
    done.state.pc == 0x80000

end QuicAsm.Refinement.Quic.Wire

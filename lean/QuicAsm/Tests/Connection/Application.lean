import QuicAsm.Spec.Connection.Conn

namespace QuicAsm.Tests.Connection.Application
open QuicAsm.Spec.Connection

private def lift {α ε : Type} [Repr ε] : Except ε α → IO α
  | .ok value => pure value
  | .error error => throw (IO.userError s!"application regression: {repr error}")

private def check (name : String) (ok : Bool) : IO Unit := do
  unless ok do throw (IO.userError s!"FAIL: {name}")
  IO.println s!"PASS: {name}"

private def key : List UInt8 := (List.range 44).map UInt8.ofNat
private def base : Conn := {
  limits := {}, role := .server, peerValidated := true
  scid := List.replicate 8 1, dcid := List.replicate 8 1
  spaces := {application := {
    key := some key, peerKey := some key
    peerSecret := some (List.replicate 32 7)}}}

private def protectWire (c : Conn) (data : List UInt8) (pn : Nat) (phase : Bool := false) :
    IO (List UInt8) := do
  let plain := data ++ List.replicate (4-data.length) 0
  let raw ← lift (encodePlain c .application (plain ++ List.replicate 16 0) 1 pn)
  let head := raw.length-plain.length-16
  let input := raw.toArray.extract 0 head ++ plain.toArray
  let input := input.set! 0 (if phase then input[0]! ||| 4 else input[0]! &&& 251)
  let keys := (spaceOf c .application).key.getD []
  return (← lift (QuicAsm.Spec.Crypto.Quic.protect keys.toArray input (head-1) head pn 1200)).toList

private def decrypt (space : Space) (wire : List UInt8) : IO (Option (Decrypted × Space)) := do
  let packets ← lift (QuicAsm.Spec.Quic.Wire.parsePackets wire.toArray 8 4)
  let some (pos, packet) := packets.head? | throw (IO.userError "missing packet")
  lift (decryptPacket base space .application packet wire.toArray pos)

private def keyPhase : IO Unit := do
  let space := spaceOf base .application
  let mut maskedPhases := []
  for n in List.range 32 do
    let wire ← protectWire base [1, UInt8.ofNat n, 0, 0] n
    maskedPhases := shortKeyPhaseBit (wire.headD 0).toNat :: maskedPhases
    let opened ← decrypt space wire
    check s!"should authenticate current keys when HP mask varies, sample {n}"
      (opened.any fun (value, state) => value.number == n && !state.recvUpdated)
  check "should exercise both masked key phase values" (maskedPhases.contains true && maskedPhases.contains false)
  let wrong ← decrypt space (← protectWire base [1] 0 true)
  check "should reject an authenticated phase that does not match its key generation" wrong.isNone
  let next ← lift (rekeyRecv space)
  let nextSender := setSpaceOf base .application {space with key := next.peerKey}
  let opened ← decrypt space (← protectWire nextSender [1] 1 true)
  check "should commit the forward key update after authentication" (opened.any fun (_, s) => s.recvUpdated && s.recvPhase)
  let stale ← decrypt next (← protectWire base [1] 0)
  check "should accept reordered old keys without rolling the current generation back"
    (stale.any fun (_, s) => s == next)
  let wire ← protectWire base [1] 0
  let tampered := wire.dropLast ++ [wire.getLast! ^^^ 1]
  check "should reject a changed authentication tag" (← decrypt space tampered).isNone

private def entry (id : Nat) : StreamEntry :=
  {newStream id false {} with send := {capacity := 100, queued := 3, sent := 3, data := [1, 2, 3]}}

private def sent : Conn :=
  let record : SentRecord := {number := 0, sentAt := 0, attempts := 1, streams := [(4, 0, 3, false)]}
  let space := {spaceOf base .application with next := 1, unacked := [record]}
  {setSpaceOf base .application space with streams := [entry 4, entry 8]}

private def acknowledgements : IO Unit := do
  let next ← lift (applyAck sent .application [(0, 1)])
  check "should release acknowledged bytes only on their owning stream"
    ((next.streams.find? (·.id == 4)).any (fun e => e.send.base == 3) &&
      (next.streams.find? (·.id == 8)).any (fun e => e.send.base == 0))

private def recordedAck : IO Unit := do
  let wire ← protectWire base [2, 0, 0, 0, 0] 0
  let (received, _) ← lift (onDatagram sent wire 1)
  check "should retain ACK effects when recording the incoming packet number"
    ((spaceOf received .application).unacked.isEmpty && (spaceOf received .application).acked == 1)
  let pending := setSpaceOf sent .application {spaceOf sent .application with ackPending := true}
  let (received, _) ← lift (onDatagram pending wire 1)
  check "should retain a pending ACK when receiving an ACK-only packet"
    (spaceOf received .application).ackPending

private def retransmit : IO Unit := do
  let space := spaceOf sent .application
  let ackOnly : SentRecord := {number := 1, sentAt := 1, attempts := 1}
  let recovery ← lift (QuicAsm.Spec.Quic.Recovery.init (recoveryConfig {}) 1 0 0 false)
  let recovery := {recovery with keys := 7}
  let c := setSpaceOf {sent with recovery} .application {space with unacked := ackOnly :: space.unacked}
  let (next, actions) ← lift (reemitLevel c .application)
  check "should retransmit outstanding stream bytes when the newest record contains only ACKs"
    (!actions.isEmpty && (spaceOf next .application).unacked.head?.any
      (fun record => record.streams == [(4, 0, 3, false)]))

def run : IO Unit := do
  keyPhase
  acknowledgements
  recordedAck
  retransmit

end QuicAsm.Tests.Connection.Application

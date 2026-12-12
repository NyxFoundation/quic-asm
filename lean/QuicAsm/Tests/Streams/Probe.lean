import QuicAsm.Tests.Streams.Support
import QuicAsm.Tests.Streams.ProofAudit
import QuicAsm.Tests.Streams.SpecTests
import QuicAsm.Spec.Ping.Protocol
import QuicAsm.Asm.Ping.Protocol
import QuicAsm.Spec.Multistream.Negotiation
import QuicAsm.Asm.Multistream.Negotiation
import QuicAsm.Asm.Multistream.Framing
import QuicAsm.Refinement.Stream.Arithmetic
import QuicAsm.Refinement.Stream.Id
import QuicAsm.Spec.Stream.Receive
import QuicAsm.Spec.Stream.Send
import QuicAsm.Asm.Stream.Receive
import QuicAsm.Asm.Stream.Send
import QuicAsm.Asm.Stream.Id
import QuicAsm.Spec.Stream.Id
import QuicAsm.Spec.Multistream.Negotiation
import QuicAsm.Asm.Multistream.Negotiation
import QuicAsm.Asm.Multistream.Framing
import QuicAsm.Spec.Ping.Protocol
import QuicAsm.Asm.Ping.Protocol

namespace QuicAsm.Tests.Streams
open _root_.CodecAsm.Rv64

def program (kind : String) : Except String SAsm.Stmt :=
  match kind with
  | "receive" => .ok QuicAsm.Asm.Stream.receive
  | "consume" => .ok QuicAsm.Asm.Stream.consume
  | "peek" => .ok QuicAsm.Asm.Stream.peek
  | "append" => .ok QuicAsm.Asm.Stream.append
  | "reserve" => .ok QuicAsm.Asm.Stream.reserve
  | "settle" => .ok QuicAsm.Asm.Stream.settle
  | "ack" => .ok QuicAsm.Asm.Stream.acknowledge
  | "stop" => .ok QuicAsm.Asm.Stream.stop
  | "negotiate" => QuicAsm.Asm.Multistream.feed
  | "neg-emit" => .ok QuicAsm.Asm.Multistream.emit
  | "neg-timer" => .ok QuicAsm.Asm.Multistream.timer
  | "ping-begin" => .ok QuicAsm.Asm.Ping.begin
  | "ping-feed" => .ok QuicAsm.Asm.Ping.feed
  | "ping-release" => .ok QuicAsm.Asm.Ping.release
  | "ping-finish" => .ok QuicAsm.Asm.Ping.finish
  | "ping-cancel" => .ok (QuicAsm.Asm.Ping.cancel false)
  | "ping-timer" => .ok (QuicAsm.Asm.Ping.cancel true)
  | "ping-quota" => .ok QuicAsm.Asm.Ping.quota
  | "ordinal" => .ok QuicAsm.Asm.Stream.ordinal
  | "id" => .ok QuicAsm.Asm.Stream.validateId
  | _ => .error "unknown leaf"

def run (kind : String) (dir : System.FilePath) : IO Unit := do
  let .ok stmt := program kind | throw (IO.userError "program")
  let code ← match stmt.lower with
    | .ok code => pure code
    | .error e => throw (IO.userError s!"lower: {repr e}")
  let .ok bytes := encodeProgram code | throw (IO.userError "encode")
  IO.FS.writeFile (dir/"protocol.S") (CodecAsm.Codegen.assembly code)
  IO.FS.writeBinFile (dir/"encoded.bin") bytes
  let .ok json := Lean.Json.parse (← IO.FS.readFile (dir/"cases.json"))
    | throw (IO.userError "JSON")
  let fs ← match Lean.fromJson? (α := Array Fixture) json with
    | .ok fs => pure fs | .error e => throw (IO.userError e)
  let mut report := s!"static_instructions={code.size}\n"
  for idx in List.range fs.size do
    let f := fs[idx]!
    check "fixture" (f.regions.size == 6 && f.expectedRegions.size == 6 && f.args.size == 8)
    let start := initial f
    let want := expected f start
    check "program mapping" ((⟨0x10000, code⟩ : CodecAsm.Rv64.Program).valid start.memory)
    let (done, trace) ← match checkedLoop ⟨0x10000,code⟩ f f.budget start 0 #[] with
      | .ok d => pure d | .error e => throw (IO.userError s!"{f.label}: {e}")
    IO.FS.writeBinFile (dir/s!"case-{idx}.before.bin") (snapshot start)
    IO.FS.writeBinFile (dir/s!"case-{idx}.after.bin") (snapshot done.state)
    IO.FS.writeBinFile (dir/s!"case-{idx}.expected.bin") (snapshot want)
    IO.FS.writeBinFile (dir/s!"case-{idx}.accesses.bin") trace
    check s!"{f.label}: snapshot, status {done.state.getReg .x10 |>.toNat}, want {f.outputs}"
      (snapshot done.state == snapshot want)
    report := report ++ s!"{idx} {f.label}: {done.steps}/{f.budget}\n"
  IO.FS.writeFile (dir/"measurements.txt") report
  IO.println s!"PASS {kind}: {fs.size} snapshots, footprints, bounds"

def main (args : List String) : IO Unit := do
  match args with
  | ["spec"] => SpecTests.run
  | [kind,dir] => run kind dir
  | _ => throw (IO.userError "usage: streams-probe leaf directory")
end QuicAsm.Tests.Streams

-- Lake executables bind the entry point to a root-level main of the root module.
def main (args : List String) : IO Unit := QuicAsm.Tests.Streams.main args

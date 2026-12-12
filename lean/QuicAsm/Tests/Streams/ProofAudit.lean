import Lean
import QuicAsm.Refinement.Stream.Arithmetic
import QuicAsm.Refinement.Stream.Framing
import QuicAsm.Refinement.Stream.IdTrace
import QuicAsm.Spec.Multistream.Negotiation
import QuicAsm.Spec.Ping.Lifecycle
import QuicAsm.Spec.Stream.Delivery
import QuicAsm.Spec.Multistream.Lifecycle

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let prefixes := ["QuicAsm.Spec.Stream.", "QuicAsm.Spec.Multistream.",
    "QuicAsm.Spec.Ping.", "QuicAsm.Refinement.Stream."]
  let allowed := [`propext, `Classical.choice, `Quot.sound]
  let mut count : Nat := 0
  for (name, ci) in env.constants.toList do
    if ci.isTheorem && prefixes.any (fun p => name.toString.startsWith p) then
      let axioms ← Lean.collectAxioms name
      for ax in axioms do
        unless allowed.contains ax do
          throwError "unapproved transitive axiom {ax} in {name}"
      count := count+1
      logInfo m!"AUDIT {name}: {axioms}"
  unless count ≥ 20 do throwError "unexpected theorem audit count: {count}"
  logInfo m!"PASS automatic transitive axiom audit: {count} declarations"

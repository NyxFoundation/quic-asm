import QuicAsm.Spec.Quic.Wire.Batch
import QuicAsm.Spec.Tls.Schedule
import QuicAsm.Spec.Limits
import QuicAsm.Tests.Tls.Probe
import QuicAsm.Tests.QuicWire.ProofAudit
import QuicAsm.Tests.QuicCrypto.ProofAudit
import QuicAsm.Tests.CertificateAuth.ProofAudit
import Lean
import Lean.Util.CollectAxioms
import Lean.Elab.Command

-- Fail the build if any theorem in this package acquires a nonstandard dependency.
run_cmd do
  let env ← Lean.getEnv
  let allowed := [`propext, `Quot.sound, `Classical.choice]
  for (name, info) in env.constants.toList do
    if (`QuicAsm).isPrefixOf name && info.isTheorem then
      for dependency in ← Lean.collectAxioms name do
        unless allowed.contains dependency do
          throwError "Unexpected proof dependency in {name}: {dependency}"

#print axioms QuicAsm.Spec.Limits.defaults_valid

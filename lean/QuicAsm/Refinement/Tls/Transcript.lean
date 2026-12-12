import QuicAsm.Refinement.Tls.Helpers

namespace QuicAsm.Refinement.Tls

private theorem sha256_size (message result : List UInt8)
    (h : CryptoAsm.Spec.Crypto.SHA256.hash message = .ok result) : result.length = 32 := by
  cases hp : CryptoAsm.Spec.Crypto.SHA256.padding message.length with
  | error e => simp [CryptoAsm.Spec.Crypto.SHA256.hash, hp, bind, Except.bind] at h
  | ok suffix =>
    cases hs : _root_.CryptoAsm.Spec.Crypto.Sha2.foldBlocks 64 (by decide) CryptoAsm.Spec.Crypto.SHA256.compress
        CryptoAsm.Spec.Crypto.SHA256.initial (message ++ suffix) with
    | error e => simp [CryptoAsm.Spec.Crypto.SHA256.hash, hp, hs, bind, Except.bind] at h
    | ok state =>
      simp [CryptoAsm.Spec.Crypto.SHA256.hash, hp, hs, bind, Except.bind, pure, Except.pure] at h
      subst result
      simp [_root_.CryptoAsm.Spec.Crypto.Sha2.State.toBytes, _root_.CryptoAsm.Spec.Crypto.Sha2.encodeBE]

theorem transcript_hash_size (input result : QuicAsm.Spec.Tls.Bytes) (limit : Nat)
    (h : QuicAsm.Spec.Tls.Schedule.hash input limit = .ok result) : result.size = 32 := by
  unfold QuicAsm.Spec.Tls.Schedule.hash at h
  dsimp at h
  split at h
  · change (Except.error QuicAsm.Spec.Tls.Error.limit : Except QuicAsm.Spec.Tls.Error _) = .ok result at h
    cases h
  · cases hs : CryptoAsm.Spec.Crypto.SHA256.hash input.toList with
    | error e => simp [hs, Except.mapError, bind, Except.bind] at h
    | ok digest =>
      simp [hs, Except.mapError, bind, Except.bind, pure, Except.pure] at h
      subst result
      simpa using sha256_size input.toList digest hs

theorem synthetic_message_size (input result : QuicAsm.Spec.Tls.Bytes) (limit : Nat)
    (h : QuicAsm.Spec.Tls.Schedule.messageHash input limit = .ok result) : result.size = 36 := by
  cases hh : QuicAsm.Spec.Tls.Schedule.hash input limit with
  | error e => simp [QuicAsm.Spec.Tls.Schedule.messageHash, hh, bind, Except.bind] at h
  | ok digest =>
    simp [QuicAsm.Spec.Tls.Schedule.messageHash, hh, bind, Except.bind, pure, Except.pure] at h
    subst result
    have hd := transcript_hash_size input digest limit hh
    simp
    omega

end QuicAsm.Refinement.Tls

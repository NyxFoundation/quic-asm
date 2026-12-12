# quic-asm

Verified Lean 4 QUIC/TLS layer of the asm family: M2b QUIC-side keys (Initial and
updated keys, nonces, packet-number protection, Retry), M3 (TLS 1.3 handshake
codec and schedule, QUIC wire codec, loss recovery, stream layer), the
connection state machine with loopback tests, certificate-chain
authentication, and the M4 stream-protocol layer (multistream-select, libp2p
Ping) with its limits vocabulary.

## Layout

| Path | Contents |
| --- | --- |
| `lean/QuicAsm/` | Executable specs (`Spec/{Quic,Tls,Stream,Connection,Multistream,Ping,Limits}`), proof assets (`Refinement`), probe/proof-test modules (`Tests`) |
| `asm/rv64/QuicAsm/Asm/` | LeanAsm-based ASM leaves for TLS, QUIC wire, recovery, streams, multistream and Ping |
| `asm/x86-64/` | Kraken-verified x86-64 track (first family application target; placeholder until the leaf port unit) |
| `platform/` | Host adapter glue (deferred unit) |
| `tests/` | Python differential harnesses per area |
| `bench/` | Instruction-count and resource measurements (deferred unit) |

## Dependencies

| Dependency | Pin |
| --- | --- |
| Lean toolchain | `leanprover/lean4:v4.35.0` |
| [codec-asm](https://github.com/NyxFoundation/codec-asm) | `6f6ca3a505e970926cb12ac6b387b20e806435f7` (M1 codecs, frozen RV64 base, encode helpers) |
| [crypto-asm](https://github.com/NyxFoundation/crypto-asm) | `cd525d8fc678929393c6e09daa757f7d73d785ee` (M2 crypto leaves, certificates, Peer-ID codecs) |
| [Kraken](https://github.com/AeneasVerif/kraken) | `58b530af382b0739e72531ff0a153f284b792873` (family pin, goldilocks-asm pattern) |

Provenance: assets extracted from [NyxFoundation/p2p-asm](https://github.com/NyxFoundation/p2p-asm)
(see `LICENSES/`). Family standard: [verity@d67f082/docs/asm-standard/ARCHITECTURE.md](https://github.com/NyxFoundation/verity/blob/d67f082ae2f85d1c557bab1e9ed39f13aea9a5f7/docs/asm-standard/ARCHITECTURE.md).

## Build

```sh
lake build
lake exe quic-asm-tests
lake exe quic-asm-kraken-smoke
lake env lean lean/QuicAsm/Tests/Axioms.lean
```

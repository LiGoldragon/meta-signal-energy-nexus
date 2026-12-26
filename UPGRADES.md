# Upgrades

## 0.12.0 — signal-energy-nexus 0.12.0

Pins the ordinary contract's 0.12.0. This contract's own wire, text and
digest do not change. The test of the contract written by hand in 0.5.0 is
gone, with its fixture.

## 0.11.1 — Configure the typed Codex program

`Configure.CodexProgram.<path>` replaces `Configure.Program.{ Codex <path> }`.
The untyped `Path` and the unused Flow choice are gone.
`Configure.Credentials.<path>` is unchanged. Meta imports both types from the
ordinary contract. The meta greeting changes; update the daemon and clients together.

## 0.11.0 — Paths for Energy's provider emissions

The meta contract defines `CodexProgram` and `ClaudeCredentials` as distinct path types, shared by the Nexus Memory and the emissions that need them. `Configure.Credentials.<path>` carries `ClaudeCredentials`; `Configure.Program.{ Codex <path> }` keeps its existing text and bytes. Energy applies both settings on its meta socket. Existing values keep their text and archive shapes, but the new Ethos moves the greeting digest.

## 0.10.0 — signal-energy-nexus 0.11.0: a recipient is Flow's Faculty; Flow's train

Pins signal-energy-nexus 0.11.0, whose `Recipient` is Flow's `Faculty`, `{ Role Domain }`, where it was the three-field address. This contract's own types are unchanged, but `Set.Reminder` and `Set.RemoveReminder` carry a `Reminder`, and so does every output that echoes one (`Configured.Set`), so the wire changes with it: a reminder's datom text is `Configure.Reminder.{ Codex Low { Code energyNexus } }`, where it was `{ Mind energyNexus Sol }`, and its archive is the faculty's. The lines of `tests/fixtures/` that hold a reminder are new, printed by `tests/wire_fixtures.rs` with `WIRE_FIXTURES_WRITE`. A word a Nexus minted is written with a lowercase initial; a fixed word (`Code`, `System`) keeps its spelling.

The contract digest moves, `2349818453809797521` to `1403512589765253583`, so a 0.7.4 peer is refused at its greeting: `ethos/signal.ethos` takes the leading colon on its crate import, `:signal_energy_nexus:[ ... ]`, which changes the text the digest covers. Signal 13 writes a refused greeting's receipt as `ContractMismatch.<digest>`, its native refusal.

The pins are Flow's train: signal 13.0.0 (`5864ab82392be20e01708a01c92c2e3638c49461`), datom-codec 0.40.0 (`740e59ca7f30ab6faa675537d896fb9a38f46d1c`), protos 0.37.0 (`e1d7e966f5c2fbaa62c6fa543f1717f461eaa2a3`) and ethos-zero 36.0.0 (`e6081fccf52a60b8facd8f66b79f733f5e093689`); the generated Rust derives `Compositional`. The dev-dependency `signal-flow` is replaced by `flow-ethos` (Flow 0.99.0, `58d9a7aef57b064bfa62de4a36730e0ea57de3dd`), for the `Role` and `Domain` a test builds a faculty from. signal-energy-nexus 0.11.0 is pinned at its published revision, `5ab42b288d28db749c1889f9605e3189b6e51247`.

## 0.7.4 — 0.7.3 is held off main

0.7.3, the pin of signal-energy-nexus 0.9.0 (guuc 234), waits on his review on the branch `guuc-held-08ec3a`, and main takes it back: this contract is 0.7.2's, pinning signal-energy-nexus 0.8.1 (`3ff43e1`), under a new number. If 234 goes ahead, the branch is folded back.

## 0.7.2 — signal-energy-nexus 0.8.1, on Flow's in-tree contract

Pins signal-energy-nexus 0.8.1 (`3ff43e1`), whose reminder `Address` is the Flow Nexus's in-tree signal-flow 0.90.0 (`flow` at `19f2332`, Flow 0.97.1 to 0.97.3), and takes Flow's signal 11.2.1 (`da03529`), datom-codec 0.35.0 (`8c83c8e`) and protos `88d3cdb` by the rev strings Flow writes, so one of each stands in a graph that holds both. The test-only signal-flow is the same in-tree crate. No type this contract names changes: its wire fixtures and its digest are unchanged.

## 0.7.1 — signal-energy-nexus 0.8.0

Pins signal-energy-nexus 0.8.0 (`87f3c38`), whose `Read` carries `TurnEndSubscription`. No type this contract names changes, so its own wire and digest are unchanged; the pin moves so one package links one signal-energy-nexus.

## 0.7.0 — signal-energy-nexus 0.7.0: a target governs the Week and FableWeek windows; ConfigureRefused is typed

Pins signal-energy-nexus 0.7.0 (`869c8d7`): `Target.SpendBy` is `{ Hours Percent }` in place of `{ Instant Percent }`, the hours before the window resets that the target falls, recurring with every reset (datom text `SpendBy.{ 48 80 }`).

A target governs both week windows, Week and FableWeek (Fable's ruling oxgm); the Session takes none. `Set.WindowTarget` is removed, and the signal's `WindowTarget` type with it: `Set.Target.ProviderTarget` sets one provider's target, applied to its Week and FableWeek windows, the Session window takes none (the session is a ceiling on the rate of work) and is paced evenly; the bound of its hours stays the Week window. Every `Set` variant after `Target` moves down one tag, so every line holding a `Set` in `tests/fixtures/` is 0.7.0's.

`ConfigureRefused` is an enum in place of a string: `ConfigureRefused.TargetExceedsWeek.ProviderTarget` refuses a target whose hours exceed the Week window's duration (as the daemon's held reading says; with no reading held it is accepted), carrying the target as sent, and `ConfigureRefused.RuleRefused.String` is the refusal in words, as the string was. Datom text `ConfigureRefused.RuleRefused.«the program is not installed»`; Rust `ConfigureRefused::RuleRefused(String)`.

The digest is the authored `signal.ethos`'s, and it moves with the text: `192963525083358617` at 0.6.0, `2349818453809797521` now (the comment edits that moved it before, `-6093066433882140382` and `5914257489826601562`, are subsumed), so a 0.6.0 peer is refused at its greeting. `tests/fixtures/` holds the lines that carry a `Set`, a refusal and the contract identity as 0.7.0 writes them.

## 0.6.0 — generated from Ethos by ethos-zero 28.0.0; signal-energy-nexus 0.6.0

Every type of its own is generated by ethos-zero 28.0.0 (`970459d`), a build dependency, from `ethos/signal.ethos` into `src/generated/signal.rs`; `build.rs` regenerates it at every build and refuses a committed file that differs. The `wire!` declarations are gone. Pins signal-energy-nexus 0.6.0 (`5c1ff2f`), which reorders its own outputs (`Redeemed` before `Changed`) and names `Refused`; none of those types is this contract's. The contract's identity is still the digest of `ethos/signal.ethos`.

The Ethos imports `Caller`, `ProviderTarget` and `WindowTarget` from signal-energy-nexus (`Set.Target.ProviderTarget`, `Set.WindowTarget`), where 0.5.0 declared its own `ProviderTarget` and `WindowTarget` and wrote `Target.{ Provider Target }` in place: one type each, shaped as before. They are re-exported here as the other ordinary types are.

The value wire does not move. `tests/hand_and_generated.rs` freezes the 0.5.0 hand declarations (and the ordinary ones they carry) and archives a value of every type and every variant through both: the bytes are one, each reads back as the other, and the datom texts are one. `tests/wire_fixtures.rs` still holds every value against the 0.4.0 bytes and texts.

The greeting moves once: ethos-zero 28 refuses the 0.5.0 text (`Duplicate.Input`), so the digest is now `192963525083358617` (was `-4620172360499517031`) and a 0.5.0 peer is refused at its greeting. `tests/fixtures/contract.txt` holds the new identity.

Rust names: `Query` is `Input`, `Response` is `Output`, `ProgramPath` is `Program_Data`; the caller's fields are signal-energy-nexus's `ProcessId` and `UserId`.

**The schedule's settings** (meta-signal-energy-nexus `schedule-pace`, d2be0db and dd6ec2b, carried onto the generated contract). `Set` gains `Span`, `RemoveSpan.Span`, `Override`, `RemoveOverride.Override`, `Baseline` and `TimeZone`, each configured one at a time: `Configure.Baseline.20`, `Configure.Span.{ [ Monday Tuesday Wednesday Thursday Friday Saturday Sunday ] 8 22 100 }`, `Configure.Override.{ 1794859200 1794866400 0 }`, `Configure.TimeZone.«America/Mexico_City»` (the system's zone stands until one is set). Each type is signal-energy-nexus's Library type (now at `8c861ec`), and `Target.SpendBy` carries an instant and a percent. Every `Set` archive grows to the size of `Span`, so every line holding a `Set` or a `Target` in `tests/fixtures/` is 0.6.0's; `tests/hand_and_generated.rs` proves only the types 0.6.0 leaves unchanged.

## 0.5.0 — signal 11.0.0, signal-energy-nexus 0.5.0 on signal-flow 61.0.0

Branch-only preparation for the Flow 0.54.7 rollout; deployed with it, in the same Home generation, with signal-energy-nexus 0.5.0 and energy-nexus 0.3.2.

Repins signal 10.3.0 to 11.0.0 (`6d4eb74`), datom-codec to `09a0526`, protos to `c93b598` and signal-energy-nexus to 0.5.0 (`7ca10eb`), which carries signal-flow 61.0.0 (`4871bb8`, the contract Flow 0.54.7 is built with). `signal` declares `links = "signal"`, so a consumer carries one signal.

This crate's own types, its authored `signal.ethos` and its wire form are unchanged, and so is its contract digest; the Rust types of the recipient it reaches through signal-energy-nexus change (`Address.topic` is the `Topic` newtype). No Ethos output is generated from `signal.ethos` in this repository (it is included as text and checked by a test); nothing to regenerate.

`tests/wire_fixtures.rs` holds the wire against `tests/fixtures/`, made by 9f37cb7 (0.4.0): the rkyv bytes and the datom text of a value of every wire type and every variant, the contract digest, and the greeting and receipt that carry it. They are identical under 0.5.0. The test builds a recipient's `Address`, so signal-flow (`4871bb8`, the revision signal-energy-nexus carries) is a dev-dependency.

## 0.4.0 — no polling interval; signal-energy-nexus 0.4.0

`Set.Polling` is removed: the Energy Nexus reads a provider when a turn ends on it, when a window resets and when a reading is asked for while older than the last turn end, never on an interval, so no setting names one. `Configure.Polling.5` no longer reads, and a `Set` archive no longer carries the variant (every later variant's discriminant moves down by one; the contract digest changes with the authored `signal.ethos`). Pins signal-energy-nexus 0.4.0, which repins signal-flow 57.0.0 at `3d0a4cd`.

## 0.3.0 — signal 10.3.0, datom-codec 0.33.0, protos 0.33.0, signal-energy-nexus 0.3.0

Repins signal 10.3.0 (`7afb`), datom-codec 0.33.0 (`eabe`), protos 0.33.0 (`3c7a`), the dev generator ethos-zero 19.2.0 (`5a5d`) and signal-energy-nexus 0.3.0, whose `Recipient` names a model (signal-flow 57.0.0, `065730f`, the contract Flow 0.53.3 is built with; branch idle-0533-ff3882, not yet a main). The authored `signal.ethos` and this crate's own types are unchanged; the recipient reaches this contract through the re-export.

Known and inherited: signal-flow 57.0.0 and its flow-ethos list ethos-zero 17.0.0 (`07714b0`) as a build dependency, which carries protos 0.32.2 and datom-codec 0.32.2 into the lock beside the 0.33.0 pair.

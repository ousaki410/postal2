# P3-WP04 Scope Correction — Micro Independent Acceptance

**Micro audit status:** `PASS` (for the Scope Correction Addendum's accuracy within its stated scope)
**WP04 overall acceptance:** remains `PARTIAL` — unchanged by this micro audit.
No audited file was modified; outputs confined to `analysis/phase3/independent_acceptance/P3-WP04-SCOPE-CORRECTION/` (9 files). All conclusions below rest on evidence recomputed in this session (ELF vtable reads, nm, disassembly address map, addr2line, direct file reads, hash recomputation), not on addendum wording.

## A. Artifact integrity — PASS

Scope Correction directory has exactly 8 files; its manifest lists 7 entries, excludes itself, and every hash recomputes. All 6 CSVs parse (unique headers, uniform widths, unique IDs). WP03 (31), WP04 (23), Errata (7), first audit (15), supplemental audit (8), and DB/ELF/Parser/disassembly baselines are hash-identical before/after this micro audit (post mismatches: []).

## B. SV13 three-level scope — PASS

SC-01..SC-05 genuinely separate `TICK_FUNCTION_LOCAL`, `BROWSE_IMPLEMENTATION_LOCAL`, and `TRAVEL_SUBSYSTEM_WIDE`. The historical overbroad sentence survives only as a quoted historical claim with FAIL status; the corrected statements carry explicit scope limits, E05 is composite-partial, and E06 refuses subsystem exhaustiveness. No global exclusivity language remains in operative text.

## C. Browse dispatch target `+0xd8` — PASS (independently reproduced)

Tick load `mov esi,[eax+0xd8]` at `0x81dd5c9`, call at `0x81dd631` (addr2line `UnGame.cpp:2717`). Independent ELF read of the `UGameEngine` vtable (symbol `0x847cca0`): object vptr slot `+0xd8` → **`0x81d31a0`**; slot `+0xdc` → `0x81d6b60` (LoadMap corroboration). `0x81d31a0` is the `UGameEngine::Browse` symbol entry and the containing function of both callsites, bounded by the next symbol `UGameEngine::Init` at `0x81d4170` — identity by address equality and symbol bounds, never by name alone.

## D. Two Browse LoadMap callsites — PASS (unmerged)

- **CS1 `0x81d3d3c` (`UnGame.cpp:1179`, addr2line-confirmed):** `call [eax+0xdc]`, receiver Browse this, LoadMap args as recorded. Block entry is fallthrough after a Printf block (`0x81d3ca5`); the only jump into the searched window is internal (`0x81d3c81→0x81d3c86`), so the wider entry guard remains **unresolved** — exactly the addendum's PARTIAL limitation. Succeeding flow: zero return → `0x81d3fda`.
- **CS2 `0x81d387b` (`UnGame.cpp:1213`):** explicit precondition independently verified — `FURL::IsLocalInternal()` call `0x81d3826`, test `0x81d382b`, `je 0x81d3a48` **skips the call** when zero. Following flow: `setne` success flag then loop to `0x81d3380`. The precondition is an edge condition only; runtime satisfaction is not inferred.

The two sites differ in line, address, entry condition, and aftermath; they were not merged anywhere.

## E. E05/E06 — PASS (statuses justified)

E05 correctly stays `PARTIALLY_RESOLVED`: both hops are confirmed (Tick→Browse by address identity, Browse→LoadMap by two vcalls), but per-session traversal of either internal branch is runtime data. E06 correctly stays `RELATION_NOT_VERIFIED`: two known Browse callsites cannot enumerate the subsystem, and the addendum contains no exhaustiveness claim. Confirming the vtable target does not convert static reachability into runtime execution.

## F. WP03 manifest discrepancy — PASS (ledger accurate)

Both stale entries reproduce exactly: traceability `2091841a…→6f55570a…` (CONFIRMED_APPEND: appended claims C044–C047 now tail the 47-row file; preflight documents the append) and report `944a91a6…→86107b55…` (CONFIRMED_EDIT: preflight documents the statistics correction; current report mixes the historical line-9 framing with corrected line-376 text). Same paths, no relocation, hashes comparable, original WP03 manifest byte-identical (untouched).

## G. Acceptance disposition — PASS

SV13 currently reads `REMEDIATED_BY_SCOPE_CORRECTION` with its historical FAIL preserved in the same delta history; D06 remains PARTIAL (not auto-upgraded); D13/D14 historical FAILs retained with corrected governing values; WP03-manifest FAIL recorded as historical staleness. Runtime gaps (order, RPC delivery, LoadMap success, rendering) were upgraded nowhere. **WP04 overall remains PARTIAL.**

## H. Validation and verdict

Micro validation (07, 14 checks): PASS 14, FAIL 0, NOT_VERIFIABLE 0. No new FAIL was found in the Scope Correction Addendum; the two historical FAIL records it carries (WP03 stale manifest, SV13 original wording as history) are accurately preserved rather than hidden.

**Micro audit status: `PASS`** — the addendum's scope correction, dispatch-target identity, both Browse callsites (with CS1's entry limitation and CS2's precondition accurately bounded), E05/E06 statuses, WP03 stale-entry ledger, and disposition delta are all independently reproduced within their stated limits. This PASS certifies the addendum's precision; it does not certify runtime behavior, and **WP04 remains PARTIAL**.

# USER-NEEDS.md — the needs ledger for "children the roster cannot see"

Reconciled 2026-10-31 by the scope interviewer from the whole interview
record (features/DOCKET.md, N1 to N5, D1 to D99) against the Phase 1½
baseline ratified in D5, D6 and D7. The ledger explains and prioritizes; it
never specifies. At build only the feature files bind. The ledger of the
earlier subagent-views run (2026-08-23) is archived unchanged as
`USER-NEEDS-subagent-views-2026-08-23.md` beside this file (D99).

## Needs

- **N1** (user, wt 5) — *When a Claude Code session fans work out to
  children, whether Claude subagents, agents inside a dynamic workflow run,
  or headless CLI agents such as `codex exec` and `agy -p`, I need ccr's
  subagents view and `ccr subagents` to show every one of those children in
  the same roster: who is working, on what, for how long, how fresh, what
  each has burned, and who spawned whom, so that the observability ccr
  already gives for Claude subagents covers the ways my beta testers actually
  run subagents today.* Evidence: D12, D13, D14, D16, D19, D20, D21, D24, D25, D26, D28, D30, D32, D33, D34, D35, D36, D37, D42, D43, D44, D45, D47, D48, D49, D50, D51, D53, D54, D55, D56, D57, D60, D61, D62, D64, D65, D66, D68, D69, D98, D99 — the root vision, the owner's redirect from a
  sidecar-only reading to every child the roster cannot count (D9), the
  per-kind statistics argued out from "best effort from codex and agy's own
  records" (D16) through the measured Antigravity reading (D18, D56).
  Means, ruled: statistics read best-effort from each tool's own on-disk
  records, unknown never zero (D16); the agy conversation found by dispatch
  window across the brain tree (D18 amended by D56); ccr is Claude Code first
  and foreign usage never reaches the economy surfaces (D32, D33).
  Coverage: `scenario` — headless-children.feature, workflow-runs.feature,
  roster-doors-mixed-kinds.feature, host-survival.feature; with `structural`
  rulings D18, D32, D56 carried in DESIGN.md. Note: the count of children
  ccr cannot see rests on the named assumptions D9, D48, D49, D61 and D64
  on the fence; D21 defers a fourth headless kind.

- **N2** (user, wt 3) — *When something other than me at a terminal is
  driving the session, I need ccr to say so and point me at that tool's own
  observability, so that I never mistake ccr's partial picture for the whole
  one.* Evidence: D13, D31, D39, D40, D41, D44, D47, D62, D69 —
  sketched from the dispatcher ruling D3; the notice's wording and place
  rendered and chosen at 40 columns (D44); the machine door's field (D31);
  sessions no ccr launched deferred to the accounts-view run (D41).
  Means, ruled: one dim line, "driven by an SDK harness", first body line,
  naming no tool (D44); a `dispatcher` field after `instance` (D31).
  Coverage: `scenario` — external-dispatchers.feature. Note: the absence of
  harness-started sessions from `--all` is `absence`, fence entry D41.

- **N3** (monitoring-tool, wt 4) — *As a script or monitoring tool, I need
  one machine-readable door that carries every child of a session regardless
  of kind, who spawned whom, and each child's tokens, burn rate, cost and
  task snippet, so that I can build on ccr's picture instead of re-deriving
  it from Claude Code's files.* Evidence: D14, D19, D20, D25, D31, D36, D37, D39, D40, D49, D53, D57, D58, D63, D66, D69 — sketched from
  the door ruling D2; cost in both units Claude Code's records supply (D14);
  per-kind summaries never combined (D19); the mixed-kind JSON walked value
  by value (D20); the `--debug` channels and their reason words (D39, D52,
  D58). Means, ruled: `ccr subagents` JSON, kinds `claude`, `workflow`,
  `codex`, `agy`, `claude-headless`, one summary block per kind, no grand
  total (D20). Coverage: `scenario` — roster-doors-mixed-kinds.feature,
  external-dispatchers.feature, headless-children.feature.

- **N4** (user, wt 3) — *I need workflow runs organized in the roster the
  way Claude Code itself organizes them, so that ccr's picture and the
  pictures Claude Desktop and other monitoring tools show are one and the
  same.* Evidence: D7 — the original sketch at weight 3, amended to N5 at
  the Phase 1½ readback ("i would maybe bump N4 to 4"). Coverage: `partial`
  — superseded by N5, which carries the need at its ratified weight; nothing
  lands here on its own.

- **N5** (user, wt 4, amends N4) — *I need workflow runs organized in the
  roster the way Claude Code itself organizes them, so that ccr's picture and
  the pictures Claude Desktop and other monitoring tools show are one and the
  same.* Evidence: D12, D20, D28, D29, D30, D42, D43, D45, D54, D59, D62, D67, D69 — the group row with nested agents (D12), its zero and big ends
  (D29, D30), its finish taking the recorded name (D28), the live row at 40
  columns (D43) and the summed tokens kept against objection (D67).
  Means, ruled: one group row headed `workflow` plus the run id, agents
  nested with the lineage prefix, counts of what started and never a total
  (D12, D43). Coverage: `scenario` — workflow-runs.feature.

## Candidate needs with no interview evidence

Asked once at the close of Phase 3¼ as the domain question and declined
(D55): marking a dispatched command as not a child; a session-end export of
the per-child figures; a bell when a child fails. Listed here as the
backstop; none entered the sketch.

## Bidirectional check

- Every need carries a status: N1, N2, N3, N5 `scenario`; N4 `partial`
  (superseded by N5).
- Every feature file appears in some need's coverage: headless-children
  (N1, N3), workflow-runs (N1, N5), external-dispatchers (N2, N3),
  roster-doors-mixed-kinds (N1, N3), host-survival (N1).
- Swap test re-run at reconciliation: each statement survives its means
  being swapped; the means are recorded beside the need, not in it.

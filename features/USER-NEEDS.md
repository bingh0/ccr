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
  run subagents today.* Evidence: D12, D13, D14, D16, D19, D20, D21, D24, D25, D26, D28, D30, D32, D33, D34, D35, D36, D37, D42, D43, D44, D45, D47, D48, D49, D50, D51, D53, D54, D55, D56, D57, D60, D61, D62, D64, D65, D66, D68, D69, D98, D99, D314, D315, D316 — the root vision, the owner's redirect from a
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

## Needs transcribed from before the docket

Added 2026-12-01 with the backport (features/DOCKET.md, D103 onward). These
are the needs ccr's older feature files already served, written down from
the record: the fence, the archived subagent-views ledger, SPEC.md, the
feature files' own headers. Each row's weight is the transcriber's guess
unless its docket note says otherwise, and none of the fourteen has been
through an interview's readback; the docket marks which sentences are the
owner's and which are inferred. The ledger explains and prioritizes; only
the feature files bind.

- **N6** (user, wt 4) — *When I have several ccr instances up at once, I need each one's sidebar to say which repository it is sitting in and what state that repository is in, so that a glance at a tab tells me where I am and what is finished or in flight.* Evidence: D103, D104, D105, D106, D107, D108, D109, D110, D111, D112, D113, D114, D115, D116, D117, D118, D119, D120, D121, D122, D123. Coverage: `scenario` — git-commit-graph.feature, git-pane-placement.feature, git-pane-safety.feature, git-repo-identity.feature, git-working-tree.feature.

- **N7** (user, wt 5) — *On a subscription plan, I need to see how long I have until I hit a limit, which window is the wall, and what clearing would buy me, in plain words and at a glance, so that I can decide whether to keep going, clear, or stop.* Evidence: D124, D125, D126, D127, D128, D129, D130, D131, D132, D133, D134, D135, D136, D137, D138, D139, D140, D141, D142, D143, D144, D145, D146, D147, D148, D149, D150, D151, D152, D153, D154, D155, D193, D228, D247, D255. Coverage: `scenario` — account-limits.feature, burn-rate.feature, economy.feature, instance-lifecycle.feature, instance-persistence.feature, instance-slots.feature, sidecar-hosting.feature, statusline.feature.

- **N8** (user, wt 3) — *While Claude works, I need to see beside it what the session is doing, which tools and commands it ran and how much it has generated, so that I can follow along without scrolling the conversation.* Evidence: D156, D157, D158, D159, D160, D161, D162, D163, D164, D165, D166, D167, D168, D193. Coverage: `scenario` — feed.feature, sidecar-hosting.feature, transcripts.feature.

- **N9** (user, wt 2) — *Before I resume an old session, I need to know what resuming it would cost in context and whether its cache is still warm, so that I can choose between resuming and starting fresh.* Evidence: D163, D164, D165, D169, D170, D171, D172. Coverage: `scenario` — resume.feature, transcripts.feature.

- **N10** (user, wt 4) — *While one long operation runs and nothing new arrives, I need the dashboard to keep showing its last numbers and say how old they are, so that I never read a quiet stretch as a dead session.* Evidence: D173, D174, D175, D176, D177, D194, D195, D196. Coverage: `scenario` — liveness.feature, sidecar-hosting.feature.

- **N11** (user, wt 4) — *On a machine where the tmux launcher cannot run, native Windows and the VS Code terminal, I need ccr to give me Claude Code and the live sidecar side by side with nothing else to install or configure, so that ccr works wherever I run Claude Code.* Evidence: D178, D179, D180, D181, D182, D183, D184, D185, D186, D190, D191, D192, D193, D195, D201, D204, D205, D206, D207, D208, D209, D210, D211. Coverage: `scenario` — doctor-windows.feature, fallback-no-wt.feature, sidecar-hosting.feature, vscode-sidecar.feature, windows-launcher.feature, wt-args-builder.feature.

- **N12** (user, wt 5) — *I need ccr never to change Claude Code's own configuration or credentials, so that trying ccr, or removing it, leaves my Claude Code exactly as it was.* Evidence: D186, D187, D188, D189, D248. Coverage: `scenario` — instance-lifecycle.feature, statusline-injection.feature, wt-args-builder.feature.

- **N13** (user, wt 5) — *The sidebar draws text that other programs and other people wrote, so I need it to hold no capability beyond drawing, never reading my keystrokes, running a command, signalling a process or blocking on a planted file, so that nothing it displays can act on my session or freeze my screen.* Evidence: D197, D198, D202, D214, D223, D230, D263, D264, D269, D270, D272, D274, D275, D278, D279, D281, D285, D300. Coverage: `scenario` — instance-naming.feature, instance-resolution.feature, instance-slots.feature, pane-blobs.feature, pane-config.feature, sidecar-hosting.feature, sidecar-hotkeys.feature, subagents-view.feature.

- **N14** (user, wt 3) — *I need one key to move the sidebar between its views on every host ccr runs in, so that the view I want is always one press away.* Evidence: D197, D199, D200, D205, D212, D213, D215, D216, D217, D218, D274, D303. Coverage: `scenario` — pane-blobs.feature, sidecar-hosting.feature, sidecar-hotkeys.feature, subagents-view.feature, vscode-sidecar.feature.

- **N15** (user, wt 5) — *I need to run several ccr instances at once, each in its own terminal, with a second launch never disturbing the first and each one easy to tell apart and to address, so that I can work in many repositories and accounts side by side.* Evidence: D203, D210, D219, D220, D221, D222, D223, D224, D225, D226, D227, D228, D229, D230, D231, D232, D233, D234, D235, D236, D237, D238, D239, D240, D241, D242, D243, D244, D245, D246, D247, D248, D249, D250, D251, D252, D253, D254, D255, D256, D257, D258, D259, D260, D261, D262, D263, D302, D307, D308. Coverage: `scenario` — instance-identity.feature, instance-lifecycle.feature, instance-migration.feature, instance-naming.feature, instance-persistence.feature, instance-resolution.feature, instance-slots.feature, sidecar-hosting.feature, subagent-mirror.feature, subagents-view.feature, vscode-sidecar.feature.

- **N16** (user, wt 3) — *I need other tools to be able to show their own status in ccr's sidebar as extra views I deliberately wire up, so that one glance covers the tools I run beside Claude Code without ccr knowing anything about them.* Evidence: D264, D265, D266, D267, D268, D269, D270, D271, D272, D273, D276, D277, D278, D279, D280, D281, D282, D283, D284. Coverage: `scenario` — pane-blobs.feature, pane-config.feature.

- **N17** (user, wt 5) — *When my sessions fan out subagents, I want to see which exist, what each is doing, and what it is costing me; orchestration must not be a black box.* Evidence: D286, D287, D288, D289, D290, D291, D292, D293, D294, D295, D296, D297, D298, D299, D300, D301, D302, D303. Coverage: `scenario` — subagents-view.feature.

- **N18** (agent-consumer, wt 3) — *My tools and agents need the same facts I see, readable by machine, read-only for now; a dead panel must never cost me the facts, only the glance.* Evidence: D304, D305, D306, D307, D308, D309, D310. Coverage: `scenario` — subagent-mirror.feature.

- **N19** (operator, wt 4) — *When Claude Code changes or silences a channel, my views should degrade honestly and never lie; tomorrow's Claude Code must not wedge today's view or fabricate a roster.* Evidence: D297, D298, D310, D311, D312, D313. Coverage: `scenario` — subagent-channels.feature, subagent-mirror.feature, subagents-view.feature.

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

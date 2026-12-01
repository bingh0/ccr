# DESIGN.md — children the roster cannot see

Drafted 2026-10-31 by the scope interviewer for the agent that builds. The
human is the secondary reader; the feature files bind, this doc explains and
bounds. Edit doctrine: nobody edits this file outside a discussion — human
and agent iterate, the agent holds the pen, and every change appends one
changelog line naming the ruling that sanctioned it. The orienting document
of the earlier subagent-views run (2026-08-23) is archived unchanged as
`DESIGN-subagent-views-2026-08-23.md` beside this file [ruled: D99]; its
principles still govern the roster this run extends.

## What this feature is

The roster the 2026-08-23 run built shows Claude Code's own subagents. This
run makes it show the children it could not count: headless CLI agents
Claude runs as shell commands (`codex exec`, `agy -p`, `claude -p`), the
agents inside a dynamic workflow run, and the fact that something other
than a person is driving the session. Both doors, the sidebar's subagents
view and `ccr subagents`, render from the one roster model; nothing else in
ccr changes.

## Principles the build must not cross

1. **ccr is Claude Code first** [ruled: D32]. codex and agy are read only as
   children of a Claude Code session, best-effort and for the roster's sake.
   The economy screen, the status line, the burn model and `ccr economy
   --json` are byte for byte unchanged by any foreign child (D33); every
   quantity on them keeps one meaning, Claude Code's usage against the
   Anthropic windows. A vendor-neutral run-rate tool is a fork under its own
   name, never a ccr feature (D35).
2. **Unknown is never zero** [ruled: D16, D18]. Every foreign statistic is
   read fail-open from the tool's own records: a missing file, field or
   match leaves the figure unknown and the row says so. No figure is
   guessed, no model name invented, no presence file taken as liveness.
3. **Per kind, never combined** [ruled: D19]. Summaries are offered for
   Claude Code, codex and agy each on their own, in the JSON and on the
   pane's one foreign-kinds line; there is no grand total anywhere.
4. **Read-only toward every vendor** [ruled: D51, D54]. ccr never writes
   to, locks or renames a foreign record; a half-written line is skipped
   like a malformed Claude Code line; a record is re-read only when its size
   or modification time changed, and a large one from its tail. Stale beats
   slow: the tick never waits on a foreign file.
5. **One rule for every string** [ruled: D36, D63]. Foreign text passes the
   same control-stripping and length cap as Claude Code text at the point it
   is read. No masking of secrets: the same text is already on the feed.
6. **The suite cannot be quiet** (house doctrine, inherited). Every new file
   is in `test/wip-register.js` as whole-feature debt and leaves only as its
   steps bind.

## Shape

- **Dispatch recognition** [ruled: D23, D65, D24]: a child is counted when
  any simple command in Claude's shell call is one of the four tools with a
  prompt; a tool word inside a quoted string or comment is not a command.
  Dispatches claim records in start order, each record at most once (D66).
- **Antigravity reading** [ruled: D18, D56]: the conversation is found by
  listing the brain tree and taking the one whose first step falls inside
  the child's dispatch window, the directory map tried first as a hint;
  tokens and step timestamps come from that conversation's transcript; model
  unknown; measured against agy `1.4.8`, the version named in `--debug`
  (D53).
- **codex reading** [ruled: D16, D54]: the rollout file's cumulative token
  count, read from the tail. codex is not installed on the scoping machine;
  the measured version is whatever the build measures against.
- **`claude -p` reading** [ruled: D25]: its own transcript under the
  projects tree, costed as Claude Code's own, summed into the `claude`
  block. Rests on the named assumption D64.
- **Finish** [ruled: D60]: foreground children on the tool result's exit
  status, a timeout reading failed; background children stay live until the
  completion record, whose shape is the named assumption D61.
- **Workflow runs** [ruled: D12, D43, D28]: one group row, `workflow` plus
  the run id while live, the recorded name at the finish, counts of what
  started, agents nested with the lineage prefix, one shared slot budget.
- **Lead lines** [ruled: D44, D45, D62]: the dispatcher notice, then the
  foreign-kinds summary, both before any block, and at least one block
  always when a child exists.
- **Machine door** [ruled: D31, D20, D39, D58]: `dispatcher` directly after
  `instance`; agents with kinds and parents; one summary block per kind;
  under `--debug`, every record read as a channel entry with a `reason` word
  when unreadable. `--all` stays live ccr instances only (D40).
- **Placement** [chosen]: the builder's. The existing derivation layer
  (`src/subagents.js`) and renderer (`src/render/subagents.js`) are the
  natural homes; a reader per vendor beside them keeps D21's fourth kind a
  module away.

## Toolchain constraints

- **Dependencies are the latest stable releases** [ruled: D98], development
  and runtime alike, with no exception clause. The TypeScript hold at 5.9
  from the 0.7.0 toolchain commit is lifted [done 2026-11-30, TypeScript
  7.0.2]: the 40 step files import the exported `Registry` typedef instead of
  the registry class through `export =`, `keyof typeof MARKERS` replaces a
  `keyof` of a value in src/render/pane.js, and the parser's local `fail()`
  is a function declaration so its `never` narrows.
- Lint and dialect authority: the gherkin-node-test package, a development
  dependency since 2026-11-30 (0.12.1), which replaced the vendored
  `test/gherkin.js` (0.11.0); the five files are strict-clean under it
  [verified 2026-10-31 under 0.11.0; the full suite, both linters included,
  passes under 0.12.1, 2026-11-30].

- **Minimum Node is the 24 long-term-support line** [ruled: D314]; the floor
  within it is 24.16, the lowest gherkin-trace runs on.
- **The full aBDD toolchain** [ruled: D315]: gherkin-node-test as a package,
  docketry (`npm run docket`) and gherkin-trace (`npm run trace`, with
  treecontext-mcp beside it for the journal), run manifests committed for
  both tiers.
- **Every scenario cites a docket entry** [ruled: D316]. The scenarios older
  than the docket are tagged with entries D103 to D313, a transcription of
  rulings already on record; a new scenario carries the tag of the ruling it
  proves.

## Changelog

- 2026-10-31 — initial draft (scope interview; elective D98; archive ruling
  D99).
- 2026-12-01 — toolchain constraints added for the Node floor, the aBDD
  toolchain and the backport (D314, D315, D316).

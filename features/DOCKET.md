docket: 1

# features/DOCKET.md — the ruling record for ccr's scope runs, kept in the
# docketry grammar (docketry 0.1.0, GRAMMAR.md in that repository). Opened
# 2026-10-29 for the run "children the roster cannot see": headless CLI
# agents and dynamic-workflow agents in the subagents view and `ccr subagents`.
# Rulings use the letter D. The R-numbers quoted in older feature files
# (R10, R39, …) belong to the 2026-08-23 subagent interview, which predates
# this docket and is recorded in prose in features/DESIGN.md and the fence.

N1 2026-10-29 [I>V] user 5
  need: When a Claude Code session fans work out to children, whether Claude subagents, agents inside a dynamic workflow run, or headless CLI agents such as `codex exec` and `agy -p`, I need ccr's subagents view and `ccr subagents` to show every one of those children in the same roster, who is working, on what, for how long, how fresh, what each has burned, and who spawned whom across all those kinds, so that the observability ccr already gives for Claude subagents covers the ways my beta testers actually run subagents today. [I>V]
# Phase 0 vision, drafted by the interviewer from the owner's redirect of
# 2026-10-29 and the 2026-10-26/27 headless-CLI thread, amended once at the
# owner's request (per-child burn, lineage across kinds), then accepted as
# written: "yes, the amended vision holds". Weight 5 is the interviewer's
# guess until the Phase one-and-a-half readback.

D1 2026-10-29 [I+V]
  trig: When an observability or monitoring tool, an orchestration harness such as `t3code` among them, acts on the roster of children [I+V]
  resp: both of its roles are accommodated, the reader of the roster and the parent that spawned the children in Claude's place; whether one shape or two serves them is left to drafting [V]
  sib: none -- a Phase one role ruling; its failure cases are the unwanted twins of the rulings that refine it
  touches: none
# Phase 1 actor ruling. The interviewer listed the harness as a parent;
# the owner generalised it to "observability or monitoring tools (which
# could include orchestration harness)" and, asked whether that merges
# reader and parent, ruled: "we have to accommodate both scenarios,
# either in a unifying way, or separately does not matter to me".
# The actor set after this ruling: the developer at the sidebar; a script
# or agent at `ccr subagents`; Claude Code writing its records; a dynamic
# workflow run; a foreign CLI (codex, agy) writing its own records;
# observability or monitoring tools in either role; time. "i cannot
# think of any other actor right now."

D2 2026-10-29 [I>V]
  trig: When a monitoring tool in its reader role asks `ccr subagents` about a session whose children are of mixed kinds, Claude subagents, agents inside a dynamic workflow run and a headless `codex exec` together [I>V]
  resp: it gets back every dispatched child regardless of kind, their organization (who spawned whom), and each child's session information: token utilization, burn rate, cost, and where it can be had a brief snippet of what the child is working on, as the sidecar's roster shows it [V]
  sib: none -- refined by D20, whose resp forbids its failure case, any figure summed across kinds
  touches: D1
# Owner's words: "basically all different dispatched agents, their
# organization, and their session information (token utilization/burn
# rates/costs and if possible, brief snippet of what they are working on
# like the ccr sidecar shows)". Rule 6 check: the roster today carries
# per-child tokens and the task snippet (src/subagents.js: tokens once
# per message, description-first task column); per-child burn rate and
# cost do not exist in src/subagents.js (grep cost|burn|rate: no hits
# beyond comments), so those two are new ground, not a restatement.

D3 2026-10-29 [I>V]
  pre: ccr can tell that the session is driven by an external dispatcher or orchestration harness rather than by a person at the terminal [I>V]
  trig: When the developer looks at the subagents view of that session [I>V]
  resp: they see a notice that an external dispatcher is driving the session, pointing them at that tool's own observability, and beside it whatever children ccr can see in its usual observability lanes, the roster unchanged in shape [I+V]
  sib: none -- refined by D13 and D44; the failure case is no notice over an SDK-driven session
  touches: D1 D2
# Parent-role outcome. The owner asked first whether ccr can know it is
# wrapped at all ("there are quite possibly a million orchestration
# harnesses, and i don't use any of them"). Rule 6, verified 2026-10-29:
# (a) every transcript record carries `entrypoint`; values on this machine
# `cli` {37451 records} and `sdk-cli` {717 records} across ~/.claude/projects,
# so a harness driving Claude through the SDK or print mode is legible in
# files ccr already reads; (b) at launch the process chain above Claude is
# readable (Linux `/proc`, this session: claude <- bash <- tmux); (c) a
# sidebar exists only where ccr launched Claude, so a harness-started
# session with no ccr in the chain has no sidebar to carry the notice.
# Four options were put (notice only; notice plus what ccr can see;
# notice and stand down; nothing special). The owner interrupted a
# mis-registered pick to rule in their own words: "notice with whatever
# ccr can see in it's usual observability lanes". The option text's
# "marked as partial" was the interviewer's and is not ratified; it
# returns as a Phase 3 question. ccr never names the harness.

D4 2026-10-29 [I>V]
  trig: When a session has a dynamic workflow run in flight and the roster renders [I>V]
  resp: the run is one group row, named only when Claude Code's own record names it and otherwise shown by its run id, counting what has started rather than a total it cannot know, and each of the run's agents hangs under that row with the lineage prefix as its own block, the way Claude Code itself organizes the run [I>V]
  sib: none -- refined by D12; the failure case is a run shown as flat agents with no row
  touches: D1 D2
# Owner: "whatever is the organization that claude code deems these
# workflows, i'm not sure how the hierarchy is. remember there's a
# monitoring tool that may guide us" (workflows-conductor). Rule 6,
# verified 2026-10-29 on disk and in the conductor's reader: a run is a
# container with no transcript; its record (`wf_<id>.json`, with name,
# phases, agentCount) is written only at terminal state; live, disk holds
# the journal (`started`/`result` per agent, a `label` per agent on this CLI)
# plus `agent-<id>.jsonl` and `agent-<id>.meta.json` (agentType
# `workflow-subagent`, description = label, spawnDepth {1}); phases are
# optional script labels, unrecoverable live without the script copy.
# Three rendered shapes were put at the stressing case (live, unnamed run):
# run row with nested agents; flat tagged agents; run row only. The owner
# chose the first (the recommended one). The mockup also carried a headless
# `codex exec` row with unknown tokens; that row illustrated context and is
# NOT ratified by this pick — its shape is a Phase 2 question.

N2 2026-10-29 [I] user 3
  need: When something other than me at a terminal is driving the session, I need ccr to say so and point me at that tool's own observability, so that I never mistake ccr's partial picture for the whole one. [I]
# Sketched from D3. Interviewer-inferred; readback pending.

N3 2026-10-29 [I] monitoring-tool 4
  need: As a script or monitoring tool, I need one machine-readable door that carries every child of a session regardless of kind, who spawned whom, and each child's tokens, burn rate, cost and task snippet, so that I can build on ccr's picture instead of re-deriving it from Claude Code's files. [I]
# Sketched from D2. Interviewer-inferred; readback pending.

N4 2026-10-29 [I] user 3
  need: I need workflow runs organized in the roster the way Claude Code itself organizes them, so that ccr's picture and the pictures Claude Desktop and other monitoring tools show are one and the same. [I]
# Sketched from D4. Interviewer-inferred; readback pending. Swap test:
# survives swapping the rendering (group row vs other) as long as the
# run's membership stays legible; it dies only if "Claude Code's own
# organization" is swapped, which is the need, not the means.

N5 2026-10-29 [V] user 4 amends N4
  need: I need workflow runs organized in the roster the way Claude Code itself organizes them, so that ccr's picture and the pictures Claude Desktop and other monitoring tools show are one and the same. [V]
# Phase one-and-a-half readback: "yes, the why is captured, i would maybe bump N4 to
# weight 4". Same words, weight raised from {3} to {4} by the owner.

D5 2026-10-29 [V] ratifies N2
  resp: the needs sketch as read back at Phase one-and-a-half stands: N1, N2 and N3 as written, N4 as amended by N5 [V]
  touches: none
# "yes, the why is captured". One ratifies entry per inferred need; this
# one covers N2, D6 covers N3.

D6 2026-10-29 [V] ratifies N3
  resp: as D5, for N3 [V]
  touches: D5

D7 2026-10-29 [V] ratifies N4
  resp: as D5, for N4, whose effective shape is N5 [V]
  touches: D5

D8 2026-10-30 [I]
  trig: When a child reaches the session by a route Claude Code's own records never carry, a grandchild a headless CLI spawned for itself among them, or when the dispatch record exists but the child's own trail is unreadable [I]
  resp: ccr is smart enough to know when the sidecars are not reporting the full picture, i.e. the default scenario [V]
  -> fence-assumption roster-completeness
  touches: D2 D3
# Boundary question at the close of Phase one-and-a-half, first answer,
# the owner's words. The interviewer reads "the default scenario" as:
# a partial picture is the ordinary case, and ccr is assumed to know it is
# partial rather than present the roster as the whole. Rule 6, 2026-10-30:
# the claim is not decidable on this machine. In principle a headless
# dispatch is legible as a Bash tool_use record carrying the command text
# in the session transcript, but a grep of ~/.claude/projects for
# `codex exec`, `agy -p` and `claude -p` inside Bash tool calls finds only
# prose that mentions them (7 files, all discussion), no real dispatch;
# the owner runs none of these tools. The reopening condition is the
# interviewer's. Whether "knows" means a visible marker, a count, or a
# refusal to claim completeness is a Phase 2 question, not settled here.

D9 2026-10-30 [I>V] amends D8
  trig: When ccr cannot say how many children the session has, whatever route a child took to reach it [I>V]
  resp: ccr is smart enough to know when the sidecars are not reporting the full picture, i.e. the default scenario [V]
  -> fence-assumption roster-completeness
  touches: D8 D2 D3
# The owner, offered the D8 condition as written, a narrower one (only an
# unreadable trail reopens it) and a broader one, took the broader: "any
# child ccr cannot count". The statement is unchanged; only the reopening
# condition widens from named routes to the count itself. D8's trig was
# the interviewer's; this one was drafted by the interviewer and picked.

D10 2026-10-31 [V] ratifies D9
  resp: the roster-completeness assumption and its reopening condition stand as read back [V]
  touches: D9
# "yes, D9 stands as read back". Ratifying the effective shape of the
# D8/D9 chain; D8's interviewer-drafted trigger is history under it.

D11 2026-10-31 [I]
  pre: Claude ran the shell command `codex exec "map the auth flow before touching tests"` {40 seconds} ago and the command is still running [I>V]
  trig: When the subagents view renders [I>V]
  resp: the roster shows one block for that child: kind codex, task "map the auth flow before touching tests", age {40 seconds}, and where a Claude subagent would show tokens it says the count is unknown rather than showing zero [I>V]
  why: {40 seconds} is the interviewer's: long enough to read as running, short enough that no completion is expected [I]
  sib: none -- superseded by D16
  serves: N1
  touches: D2 D9
# Phase 2 happy path, headless CLI child row. "yes, that path reads
# right". Fact behind the pre (rule 6, stated to the owner): Claude Code's
# transcript records a headless dispatch only as the Bash tool_use that
# launched it, so kind, task and start time come from the command line and
# nothing more arrives until the tool_result. Tokens-unknown honours D9:
# a number ccr cannot know is said to be unknown, never shown as zero.

D12 2026-10-31 [I]
  pre: a dynamic workflow run `wf_3cfcaff8` has been in flight for {2 minutes} with no name in Claude Code's record yet, and its journal shows {3} agents started, labelled `w1-schema`, `w2-maxturns` and `w3-default`, the first two finished and the third still working [I>V]
  trig: When the subagents view renders [I>V]
  resp: the roster shows one group row for the run headed by `wf_3cfcaff8`, saying {3} started and not a total, and under it three agent blocks with the lineage prefix, each showing its label as its task, `w1-schema` and `w2-maxturns` marked done and `w3-default` live with its age and tokens, the way any Claude subagent block reads today [I>V]
  why: {2 minutes} and {3} are the interviewer's: a run old enough to have finished some agents and young enough to be unfinished; three is the smallest count that shows done and live side by side under one row [I]
  sib: none -- the failure case is the run shown as flat agents with no row, which D4 already rules out
  serves: N1 N5
  spread: The group row counts what has started, never a total
  touches: D4 D2
# Phase 2 happy path, workflow run row. "yes, that path reads right".
# Rule 6, verified 2026-10-31 on a real run under ~/.claude/projects/…/
# <session>/subagents/workflows/wf_3cfcaff8-a01/: journal.jsonl carries
# {"type":"started",agentId,label} and {"type":"result",…} per agent;
# agent-<id>.meta.json carries agentType, description (= label),
# spawnDepth {1}; the terminal record workflows/wf_<id>.json (workflowName,
# agentCount, status, totalTokens) is written only when the run ends, and
# on that run workflowName was null. The run id shown is the directory's
# name without the Claude-side suffix; the rendered form is a Phase 3
# mockup question if the owner wants the suffix kept.

D13 2026-10-31 [I]
  pre: the session's transcript records say it is driven through the SDK rather than by a person at the terminal, and Claude has dispatched {2} subagents, an explorer and a reviewer, both still working [I>V]
  trig: When the subagents view renders [I>V]
  resp: the view opens with one notice line saying an external dispatcher is driving this session and that its own observability holds the fuller picture, naming no tool, and under it the two subagent blocks render exactly as they would in any session, unchanged in shape [I>V]
  why: {2} is the interviewer's: the smallest roster that shows the notice sits above blocks rather than replacing them [I]
  sib: none -- the failure case, no notice over an SDK-driven session, is the absence the resp forbids
  serves: N2 N1
  touches: D3 D1
# Phase 2 happy path, external dispatcher notice. "yes, that path reads
# right". Rule 6, verified 2026-10-29 (D3 note): every transcript record
# carries `entrypoint`; values on this machine `cli` {37451 records} and
# `sdk-cli` {717 records}. The notice's exact words and placement are a
# Phase 3 mockup question; "naming no tool" is D3's ruling carried over.

D14 2026-10-31 [I>V]
  trig: When `ccr subagents` reports a child's cost [I>V]
  resp: the cost is given in both units Claude Code's own on-disk records supply, each named by its source: credits from Claude Code's own per-model credits-per-million-tokens table times the child's tokens, and dollars from the per-model dollar cost Claude Code recorded for the last session on this machine applied to the child's usage, marked derived; either is null wherever its source is missing, and both are null for a headless CLI child whose usage Claude Code never sees [I+V]
  sib: none -- the failure case is a zero where a source is missing, which the resp itself forbids
  serves: N3 N1
  touches: D2 D9
# Owner, asked where a child's cost should come from: "provide the output
# as best as we can in whatever way claude code provides it - dollar and/or
# credits if both are reported". The interviewer sharpened it to both units
# each by source, dollars marked derived, null never zero; owner: "yes,
# record that as the ruling". Rule 6, verified 2026-10-31 on this machine:
# ~/.claude.json carries cachedGrowthBookFeatures.tengu_amber_tally
# .creditsPerMillionTokens by model (opus 4.6–5.5, sonnet 4.6–5.5, haiku
# 4.5, fable 5 and 5.1) and projects.<dir>.lastModelUsage.<model>.costUSD
# with that session's token counts; a session transcript's `cost-state`
# record (written at session end, {50} of {53} session files) carries the
# same split. The polled usage record (cachedUsageUtilization) is
# account-level only: windows, dollars for some windows, spend, a surface
# breakdown; nothing per session or per child. A child's own transcript
# names its model and usage. Roads not taken: ccr ships its own price
# table (drifts, a number of ccr's own); no per-child cost at all.

D15 2026-10-31 [I]
  trig: When Claude Code's credits table is found to weigh token kinds differently, cache reads or cache writes among them, rather than one rate per token [I]
  resp: Claude Code applies its per-model credits-per-million rate to every token kind alike, cache reads included, so the child's credits figure is tokens times rate [I]
  -> fence-assumption credits-rate-uniform
  touches: D14
# Named assumption under D14's credits figure, the interviewer's; the
# table on disk carries one number per model and nothing on this machine
# says how Claude Code weights token kinds against it. Awaits the owner's
# readback with the other reopening conditions.

D16 2026-10-31 [I] amends D11
  pre: Claude ran the shell command `codex exec "map the auth flow before touching tests"` {40 seconds} ago and the command is still running [I>V]
  trig: When the subagents view renders [I>V]
  resp: the roster shows one block for that child: kind codex, task "map the auth flow before touching tests", age {40 seconds}, and its tokens, burn rate and cost filled best-effort from codex's own records on disk where ccr finds the session that matches this child, each statistic shown only as codex itself reports it, and shown plainly as unknown, never zero, wherever codex gives none or no record matches [I>V]
  why: {40 seconds} is the interviewer's, carried from D11 [I]
  sib: none -- the failure case is a zero or a guessed figure, which the resp itself forbids
  serves: N1
  touches: D11 D9 D14
# Owner, on the mixed-kind JSON path: "ccr should probably learn the
# equivalent to /usage in codex and agy if they exist on disk. then best
# effort to report the statistics that are provided, and clear when
# there's no information". Replaces D11's flat "count is unknown" with
# best-effort from the foreign CLI's own records. Rule 6, 2026-10-31, web
# only (neither tool is on this machine): codex writes
# ~/.codex/sessions/YYYY/MM/DD/rollout-<stamp>-<uuid>.jsonl with
# event_msg/token_count carrying cumulative info.total_token_usage, plus
# history.jsonl and a sqlite index; third-party accounts only, schema
# varies by version, one account reports .zst compression. Matching a
# codex session file to the Bash call that launched it is build work the
# "no record matches" clause covers. The same rule applies to `agy -p`
# under D17's assumption.

D17 2026-10-31 [I]
  trig: When Antigravity's headless CLI is found to write no per-session record on disk, or one carrying no usage, on the machine ccr runs on [I]
  resp: Antigravity's headless CLI writes a per-session record under its own home on disk that carries the statistics its own `/usage` shows [I]
  -> fence-assumption agy-records-on-disk
  touches: D16
# Interviewer's assumption; no source found. Community accounts name
# ~/.gemini/antigravity-cli/ for logs and config and a transcript.jsonl
# under a system_generated/logs path, none confirming usage fields.
# Reopens as its trigger says; until then D16's "unknown" clause carries
# every agy child.

D18 2026-10-31 [I>V] reverses D17
  resp: to fill the statistics of an `agy -p` child under D16, ccr reads that conversation's own transcript under Antigravity's home for the child's tokens and step timestamps, finds the conversation through Antigravity's map of working directory to latest conversation together with the run's time window, treats the presence lock file as no evidence of liveness, reports the model as unknown, and reads every one of these fail-open: a file or field that is missing or no longer in the shape measured on Antigravity CLI `1.4.8` leaves that statistic unknown, never zero and never guessed [I>V]
  -> structural
  serves: N1
  touches: D16 D17 D9
# D17 assumed Antigravity writes a per-session record; measured 2026-10-31
# on this machine, agy 1.4.8, five `agy -p` runs: it does. Facts:
# ~/.gemini/antigravity-cli/brain/<conversation>/.system_generated/logs/
# transcript.jsonl, one record per step with created_at, type
# (USER_INPUT, PLANNER_RESPONSE), status, and on response steps
# input_tokens, output_tokens, cache_read_tokens; the user step is written
# at start, the response step with its tokens only when the step finishes
# (a {30 second} one-turn run held {641} bytes until exit). cache/
# last_conversations.json maps cwd -> latest conversation id. presence/
# <conversation>.lock is empty and survives a clean exit (5 of 5), so it
# marks nothing live. No per-conversation record names the model. `agy -p
# /usage` works headless, {0} tokens, text or JSON, and is account-level
# window utilization by model family: the twin of Claude Code's polled
# usage, pointed at the refresh-usage scope run, not ruled here. Owner,
# asked to ratify: "if you think this is safe, and unlikely to break" —
# the interviewer's judgment, stated to the owner: read-only on the
# user's own disk, no network, no credential; breakable only by a format
# change, which the fail-open clause turns into "unknown", the D11 row.

D19 2026-10-31 [V]
  trig: When the roster carries children of more than one kind and sums their tokens, cost or burn rate [V]
  resp: the summaries are offered per kind, Claude Code, codex and agy each on their own, and never combined across kinds, because a sum across them does not make sense [V]
  sib: none -- the failure case is a grand total, which the resp itself forbids
  serves: N3 N1
  touches: D2 D14 D16
# Owner, reading the mixed-kind JSON path: "i think you have to offer
# summaries on costs/tokens/burn for cc, codex, agy separately and not
# combined since it doesn't make sense to combine them." Binds both doors
# since they render one rosterView; the pane's rendering of per-kind
# summaries is a Phase 3 mockup question. A session with Claude children
# only keeps today's single summary unchanged.

D20 2026-10-31 [I]
  pre: a session has {3} children of mixed kinds: a Claude explorer live for {3 minutes} with {120000} tokens on Fable, the agent `w3-default` live inside workflow run `wf_3cfcaff8`, and a headless `agy -p` child running for {40 seconds} whose own transcript holds one finished step of {7634} input and {1694} output tokens [I>V]
  trig: When a script runs `ccr subagents` [I>V]
  resp: the JSON lists all three under agents, each with a kind reading `claude`, `workflow` or `agy`, the workflow agent naming its run as parent, each carrying its own tokens, burn rate as tokens divided by age, and cost in both units where its source exists: the explorer {40000} tokens per minute, {1000} credits and about {12 cents} marked derived; the agy child {9328} tokens, about {14000} tokens per minute, model unknown, both costs null; above them one summary per kind, a `claude` block totalling the explorer and the workflow agent with tokens, credits, derived dollars and burn rate, an `agy` block with its tokens and burn rate and null costs, and no grand total anywhere; a session with Claude children only reads exactly as today [I>V]
  why: the counts are the interviewer's: three children is the smallest set with every kind represented; the agy figures are the ones measured on this machine today; {120000} tokens over {3 minutes} gives a round {40000} per minute and exactly {1000} credits at Fable's {8333} per million [I]
  sib: none -- the failure case is any figure summed across kinds, forbidden in the resp
  serves: N3 N1 N5
  touches: D2 D14 D16 D18 D19
# Phase 2 happy path, the machine door for mixed kinds. "yes, that path
# reads right". Burn rate = tokens / age is the interviewer's definition,
# put to the owner as needing no second record, and accepted.

D21 2026-10-31 [I>V]
  trig: When a headless CLI other than Claude Code, codex and Antigravity comes into use as a child of a session [I>V]
  resp: the roster's kinds, per-kind summaries and best-effort statistics are built to take a further kind without reshaping the doors, but no fourth kind is read in this run [I>V]
  -> fence-deferred further-headless-clis
  serves: N1
  touches: D16 D19
# Owner: "we should be able to extend to newer headless cli if they
# emerge (but for now focus on the big three)". Deferred, not declined:
# the reopening condition is the trigger. The "built to take a further
# kind" clause is a structural note for DESIGN.md at drafting.

D22 2026-10-31 [I]
  pre: the headless `codex exec` child of D16 has run for {1 minute 12 seconds} [I>V]
  trig: When Claude Code records the tool result of that command, with its exit code and output [I>V]
  resp: the block finishes like a Claude agent: exit {0} reads done with the done glyph, any other exit reads failed with the failed glyph carrying the command's last line of error, never done, and the block retires on the same clock every Claude agent uses, keyed to the tool result's own timestamp [I>V]
  why: {1 minute 12 seconds} is the interviewer's, a run long enough to have earned tokens [I]
  sib: none -- superseded by D60, whose sib line carries the failure case
  serves: N1
  touches: D16 D9
# Phase 3, the action's completion for the headless child. Three rows
# rendered at {40} columns were put: finishes like a Claude agent
# (recommended, chosen); disappears the moment it returns; stays until the
# session ends. Roads not taken: the second loses the done state and the
# failure, the third abandons the retirement ruling (R37, 2026-08-23)
# for one kind. The far side for the exit code is the tool_result record
# Claude Code writes; stderr's last line is what the failure text quotes.

D23 2026-10-31 [I>V]
  trig: When Claude's shell call begins with `codex exec`, `agy -p`, `agy --print` or `claude -p` followed by a prompt [I>V]
  resp: that call is a headless child in the roster from the moment Claude Code records the call, kind named after the tool [I>V]
  sib: D24
  serves: N1
  touches: D16 D9
# Phase 3, the misuse axis: what counts as a dispatch. Three options were
# put: first words plus a prompt (recommended, chosen); any mention,
# confirmed by the tool's own record; any mention, unconfirmed. Roads not
# taken: the second shows nothing for runs ccr cannot match to a record
# and needs the tool's home readable before a child exists at all; the
# third produces phantom children from `--help` and `echo`. The chosen
# rule misses wrappers and scripts that call a tool internally, and that
# miss is exactly the partial picture D9 says ccr owns up to.

D24 2026-10-31 [I>V] !
  trig: When Claude's shell call merely mentions one of the tools, `codex exec --help`, an `echo` of the words, a pipeline with the tool deep inside it, or a script that calls the tool internally [I>V]
  resp: no child appears in the roster for that call [I>V]
  serves: N1
  touches: D23
# The failure case of D23, unwanted: a phantom child. The script-internal
# case is a real child ccr does not see, and the roster's silence on it
# is the gap D9 names rather than a phantom.

D25 2026-10-31 [I>V]
  trig: When Claude's shell call begins with `claude -p` followed by a prompt [I>V]
  resp: the child is kind `claude-headless`, read the way D16 reads codex and agy, best-effort from its own record, which for Claude Code is the transcript it writes under the projects tree, so its tokens and model come from there; its words and tool calls are left for a later ruling; its usage is Claude Code's own, so it costs in both units from Claude Code's rates and sums into the Claude Code per-kind block, never a foreign one; and it finishes and retires under D22 like any headless child [I>V]
  sib: none -- the failure case is the child summed into a foreign block, forbidden in the resp
  serves: N1 N3
  touches: D23 D16 D14 D19 D22
# `claude -p` was the interviewer's addition to the candidate list on
# 2026-10-29, not the beta testers'. Owner, told so: "if you think it's
# conceivable it could happen, we need to have a plan for it. just never
# seen it in practice, but that doesn't mean it can't happen. i believe
# claude code would use it's current methods to spawn subagents which i
# do not believe cover claude -p". Rule 6 on the belief: Claude Code's own
# subagents are spawned in-process by the Agent tool and recorded as
# tool_use dispatches, never as a shell call, so a `claude -p` child can
# only arrive the way codex and agy do. Roads not taken: drop and defer
# (owner: a conceivable case needs a plan); read in full now (most work
# for the least-asked case; words and tool calls deferred instead).

D26 2026-10-31 [I]
  pre: a headless `codex exec` child has run for {2 hours}, Claude's shell call has not returned, and the child's own record on disk last changed {40 minutes} ago [I>V]
  trig: When the subagents view renders [I>V]
  resp: the block stays live with its age and adds how long the child's own record has been quiet, read from that record's last timestamp, with the last step the record names; where no record was matched the block shows only its age, says no record was found, and invents nothing [I>V]
  why: {2 hours} and {40 minutes} are the interviewer's: an age long past any Claude agent's, and a silence long enough that a reader would want to know of it [I]
  sib: none -- the failure case is an invented quiet time, which the resp forbids
  serves: N1
  touches: D16 D18 D9
# Phase 3, the long end of the headless child's age spread. Three rows at
# {40} columns were put: age plus the record's own quiet time
# (recommended, chosen); age only; stale like a Claude agent after the
# roster's {30 second} silence. Roads not taken: age only says nothing a
# reader can act on; the stale marker's clock belongs to the whole
# transcript, and a child with no matched record would be stale from
# birth. "quiet" is deliberately not "stale": the roster's stale marker
# keeps its one meaning. The quiet clock is the foreign record's own
# timestamps, never ccr's observation time (R37, 2026-08-23).

D27 2026-10-31 [I]
  pre: Claude launched `codex exec "map the auth flow"` {2} times within {1 minute} from the same directory, both still running, and codex has written {2} conversation records there [I>V]
  trig: When the roster renders [I>V]
  resp: two blocks appear with the same task text, told apart by age, each matched to the codex record whose start is nearest after its own shell call; a record that two calls could equally claim goes to neither, and both then read as no record found [I>V]
  why: {2} and {1 minute} are the interviewer's: the smallest repetition, close enough in time that matching has to work by order and not by gap [I]
  sib: none -- superseded by D66
  serves: N1
  touches: D16 D18 D26 D9
# Phase 3, the repeated action. Options put: two blocks each matched by
# start time (recommended, chosen); two blocks with pooled statistics
# split evenly; one block counted twice. Roads not taken: pooling shows a
# number wrong for each child rather than unknown for both, against D9;
# collapsing merges two ages and two exits into one row.

D28 2026-10-31 [I]
  pre: workflow run `wf_3cfcaff8` has ended and Claude Code has written its terminal record naming the run `review-changes` with {6} agents and a status of failed [I>V]
  trig: When the roster renders [I>V]
  resp: the group row takes the record's name `review-changes`, shows {6} of {6} and the failed status with the failed glyph, each agent under it retires on its own completion clock as today, and the row leaves when its last agent has [I>V]
  why: the name, count and status are the ones in the terminal record of the real run measured on this machine [I]
  sib: none -- the failure case is a row outliving its last agent, which the resp forbids
  serves: N5 N1
  touches: D12 D4 D22
# Phase 3, the workflow run's end. Three rows at {40} columns were put:
# row takes the name and final facts then retires with its last agent
# (recommended, chosen); row stays until the session ends; row and agents
# leave at terminal. Roads not taken: a row that never retires outlives
# every fact under it; leaving at terminal erases the failure the record
# just surfaced. Rule 6: the terminal record on disk carries workflowName,
# agentCount, status, totalTokens (D12 note); on the measured run the name
# was null, so "takes the record's name" falls back to the run id by D4.

D29 2026-10-31 [I]
  pre: Claude has launched a workflow run whose journal holds only the launched line, {4 seconds} ago, and no agent has started [I>V]
  trig: When the roster renders [I>V]
  resp: one group row appears alone, headed by the run id, saying {0} started, with nothing under it [I>V]
  why: {4 seconds} is the interviewer's, the few seconds between a run's launch and its first agent on the measured run [I]
  sib: none -- the failure case is a hidden run, which D12 and this resp forbid
  serves: N5
  spread: The group row counts what has started, never a total
  touches: D12 D4
# Phase 3, the zero end of the workflow spread. Options put at {40}
# columns: the row alone with 0 started (recommended, chosen); nothing
# until the first agent starts; the row plus a pending placeholder. Roads
# not taken: hiding the run hides a fact Claude Code already journaled;
# a placeholder is a row for a thing that does not exist. Rule 6: the
# measured journal opens with {"type":"launched"} before any started line.

D30 2026-10-31 [I]
  pre: a workflow run has {30} agents started, {12} of them live, in a pane with room for {6} blocks [I>V]
  trig: When the roster renders [I>V]
  resp: the group row takes one slot and the run's agents fill the rest live-first, the overflow line sits under the row counting the rest and naming the run's own live work, and runs and plain agents share one slot budget [I>V]
  why: the interviewer's numbers: {30} started is a real fan-out size seen on this machine's sessions, {12} live exceeds the {6} slots by enough that the overflow line has to carry names [I]
  sib: none -- the failure case is a collapsed run hiding live agents, declined in Roads not taken
  serves: N5 N1
  spread: The group row counts what has started, never a total
  touches: D12 D4
# Phase 3, the large end of the workflow spread, against the roster's
# live-first slotting and overflow naming (R15, R36, 2026-08-23). Three
# rows at {40} columns were put: row plus live-first slots with overflow
# under the row (recommended, chosen); row collapses to counts when it
# cannot hold its agents; a fixed half-share per run. Roads not taken:
# collapsing hides every live agent of the busiest thing on screen;
# a fixed share starves whichever side is busier.

D31 2026-10-31 [I>V]
  trig: When a script runs `ccr subagents` against a session whose transcript records say it is driven through the SDK [I>V]
  resp: the JSON carries a `dispatcher` field directly after `instance`, null for a session a person drives, otherwise an object saying the session is externally driven and carrying the entry point Claude Code recorded, `sdk-cli`, and no tool name [I>V]
  sib: none -- the failure case is a missing or misplaced field, pinned by the resp
  serves: N2 N3
  touches: D13 D3 D2
# Phase 3, the notice at the machine door. Options put: a field near the
# top (recommended, chosen); under --debug only; sidebar only. Roads not
# taken: hiding it behind --debug makes the reader opt in to the fact
# that it is not alone; sidebar-only breaks the two doors' mirror. The
# field sits after `instance` so the heading stays first (R-era ruling
# on the JSON contract: `instance` is always the first property).

D32 2026-10-31 [V]
  resp: ccr is a Claude Code tool first; codex and agy are read only as children of a Claude Code session, best-effort and for the roster's sake, and a run-rate tool that treats every vendor alike is a fork under its own name, never a ccr feature [V]
  -> structural
  why: the owner's: every quantity ccr shows should keep one meaning, Claude Code's usage against the Anthropic windows, so no reader has to ask which vendor a number belongs to [V]
  serves: N1
  touches: D19 D16 D18 D21 D25
# Phase 3, survival of existing behavior. The economy question (never,
# separate lines, defer to refresh-usage) was answered with a reframe:
# "ccr is inherently cc first, with agy and codex as clients being used;
# a more generic runrate client would be a fork." Per rule 2 the reframe
# became the ruling. Roads not taken: per-vendor lines on the economy
# screen; a vendor-neutral ccr. Both go on the fence as declined.

D33 2026-10-31 [I>V]
  pre: a Claude Code session has a live codex child and a live agy child in its roster [I>V]
  trig: When the economy screen, the status line, the burn model or `ccr economy --json` render [I>V]
  resp: each is byte for byte what it would be with no such children, no foreign token, dollar or credit reaches them, and the foreign usage is readable only in the roster's per-kind blocks [I>V]
  sib: none -- the failure case is a foreign token on an economy surface, forbidden in the resp
  serves: N1
  touches: D32 D19 D14 D16
# Phase 3, the behavior D32 pins. Rule 6: `grep -rlni "codex|antigravity|
# gemini" src bin` hits only src/sidecar-keys.js:63, a comment about the
# sidecar pane's keys; src/transcripts.js:25 and :227-:239 confine every
# transcript read to ~/.claude/projects; economy-model.js and burn.js
# read no files themselves. So the economy surfaces read Claude Code
# records only today, and the ruling is that this stays true.

D34 2026-10-31 [V]
  resp: per-vendor lines for codex and agy on the economy screen, the status line, the burn model or `ccr economy --json` are declined; those surfaces keep Claude Code's one meaning and foreign usage lives in the roster's per-kind blocks [V]
  -> fence-declined
  serves: N1
  touches: D32 D33 D19
# Phase 3, the road D32's reframe closed. This was the second option of
# the economy question (separate lines per vendor); the owner's reframe
# declined it with the whole axis.

D35 2026-10-31 [V]
  resp: a vendor-neutral run-rate tool, one that treats Claude Code, codex and agy alike, is declined for ccr; the owner names it a fork under its own name, and no ruling in this run shapes ccr toward it [V]
  -> fence-declined
  serves: N1
  touches: D32 D21
# Phase 3, the road D32's reframe closed. The owner: "at some point if we
# want a more generic runrate client, it would be a fork." D21's deferred
# further-headless-clis stays open: a new child kind in the roster is not
# a step toward a vendor-neutral tool.

D36 2026-10-31 [I]
  pre: a codex child's rollout record carries a task line that begins with an escape sequence which would repaint the pane, holds a zero-width mark in its middle, and runs to {20000} characters [I>V]
  trig: When the roster reads that record [I>V]
  resp: the string passes the same stripping of control and invisible characters and the same length cap ccr already applies to every Claude Code string at the point of reading, so the row and the JSON show its first {512} characters with nothing in them that can move the cursor or hide a byte, and agy transcripts and workflow journal labels are read under the same rule [I>V]
  why: {512} is the roster's existing text cap, {20000} is the interviewer's, a size no label reaches by accident [I]
  serves: N1 N3
  sib: D37
  spread: A foreign record's text gets the rule every Claude Code string gets
  touches: D16 D18 D12 D23
# Phase 3, trust boundary. Provenance: src/sanitize.js:1-12 states the
# rule for Claude Code strings (strip every C0/C1 control, DEL and the
# zero-width marks at ingestion); src/subagents.js:69 TEXT_CAP = 512 and
# :154 the choke point where roster strings are stripped and capped.
# Options put: same rule as Claude Code strings (recommended, chosen);
# stricter, printable ASCII only for foreign sources; show raw, trust the
# vendor. Roads not taken: an ASCII allowlist loses real non-Latin task
# names; raw rendering lets a web page a codex child fetched repaint
# the user's terminal.

D37 2026-10-31 [I>V] !
  pre: a codex child's rollout record carries a task line that begins with an escape sequence which would repaint the pane [I>V]
  trig: When the roster reads that record [I>V]
  resp: the escape sequence reaches the pane or the JSON as written [I>V]
  serves: N1 N3
  touches: D36
# The unwanted twin of D36: a foreign record rendering raw.

D38 2026-10-31 [I]
  pre: two Claude Code sessions run in one working directory, each with its own ccr; session A dispatches `agy -p` at {10:00:00} and session B dispatches `agy -p` at {10:00:20}, so Antigravity's map of directory to latest conversation names B's conversation only [I>V]
  trig: When session A's roster fills its agy child's statistics [I>V]
  resp: A's row stands on A's own transcript record of the dispatch, A reads an agy conversation only if that conversation's first step falls between A's dispatch start and its end, B's conversation began {20 seconds} after A's dispatch and is refused, so A's row reads no record found and B's tokens never appear in A's roster, and the same holds for a codex child and its rollout file [I>V]
  why: {20 seconds} is the interviewer's, long enough that the two dispatches are plainly distinct and short enough that both are live together [I]
  sib: none -- superseded by D57
  serves: N1 N3
  touches: D18 D27 D26 D16
# Phase 3, per-instance isolation. Provenance: Antigravity's
# cache/last_conversations.json holds one latest conversation per
# working directory (measured 2026-10-31 on agy 1.4.8); D18 finds a
# conversation through that map plus the run's time window, and this
# ruling pins what the window means: the conversation's first step
# must fall inside the dispatch's own start-to-end. Options put: A keeps
# its own child with statistics unknown (recommended, chosen); nearest
# conversation wins; unknown whenever two sessions share a directory.
# Roads not taken: nearest-wins shows B's tokens on A's row for as long
# as the map points at B; blanket unknown loses the statistics in the
# common one-dispatch case.

D39 2026-10-31 [I>V]
  pre: a session holds a workflow run, a codex child whose rollout file was found, and an agy child whose conversation D38 refused [I>V]
  trig: When a script runs `ccr subagents --debug` [I>V]
  resp: the `channels` list keeps its existing entries in their names and order and adds one entry per record read in the same shape, name, path, age of the newest event and readable, so the workflow journal and the codex rollout appear with their ages, the refused agy conversation appears readable false with a null age, and nothing else in the JSON changes [I>V]
  sib: none -- the failure case is a record read and not listed, forbidden in the resp
  serves: N2 N3
  touches: D31 D18 D38 D16 D12
# Phase 3, survival of --debug. Provenance: R34 and bin/ccr.js:418-426,
# the channels entry shape {name, path, lastEventAgeMs, readable};
# src/subagents.js:117-122 ChannelReport. Options put: every record
# read, foreign ones included (recommended, chosen); Claude Code channels
# only; a separate sources list. Roads not taken: a narrow list leaves
# the reader no way to see which agy file a row's numbers came from; a
# second list is one shape in two places.

D40 2026-10-31 [I]
  pre: a harness has started a Claude Code session through the SDK, no ccr launched it, and it has spawned {3} subagents, while one ccr instance named `west` is live on another session [I>V]
  trig: When a script runs `ccr subagents --all` [I>V]
  resp: the JSON lists `west` alone, exactly as it does today, and the harness session and its {3} subagents are absent, because `--all` reads every live ccr instance and a session ccr did not launch is not one [I>V]
  why: {3} is the interviewer's, enough subagents that their absence is visible if the reader expects them [I]
  sib: none -- the failure case is a harness session listed, forbidden in the resp
  serves: N2 N3
  touches: D31 D13 D3
# Phase 3, the dispatcher with no sidebar. Provenance: bin/ccr.js:460-467,
# --all is listLive over ccr's own instances. Options put: nothing, --all
# means live ccr instances (recommended, chosen); also list harness
# sessions under their own key; defer the axis to the accounts-view run.
# Roads not taken: an `unowned` key widens --all past ccr's instances
# for the first time, which is the accounts view's question, not this
# run's. The absence itself is deferred, D41.

D41 2026-10-31 [V]
  resp: sessions no ccr launched, such as a harness-started session driven through the SDK, stay outside every ccr door in this run, and whether an accounts-wide view should list them is a question for the accounts-view run [V]
  -> fence-deferred
  serves: N2
  touches: D40 D31
# The deferral D40 names. Reopens when the accounts-view run opens.

D42 2026-10-31 [I]
  pre: a codex child dispatched {2 minutes} ago with the prompt "rewrite every test in test/ to use node:test and drop mocha" has a rollout record at step {6} with {41000} tokens, and an agy child dispatched {2 minutes} ago has no record found, in a pane {40} columns wide [I>V]
  trig: When the roster renders [I>V]
  resp: each child's head row carries the bare tool word in the type column, the prompt as dispatched in the task column cut to the room left, and age and tokens on the right with `?` where its record gives none, and the activity row carries the record's last step with its age, or no record found [I>V]
  why: {40} is the sidebar's measured width, {2 minutes} and step {6} are the interviewer's, {41000} tokens is a size the token column must abbreviate, and the prompt is chosen long enough to be cut [I]
  sib: none -- the failure case is a row shape other than the one rendered, pinned by the resp
  serves: N1 N5
  touches: D11 D16 D26 D36 D20
# Phase 3, the codex and agy row shape. Three candidates rendered through
# src/render/subagents.js headRow at {40} columns: tool word as the type
# (recommended, chosen); the full command word `codex exec` / `agy -p`
# as the type; `headless` as the type with the tool named on the
# activity row. Roads not taken: the full command word costs the prompt
# five characters a row for a fact the activity row and the JSON kind
# already carry; a `headless` type makes the overflow roll-call (R36)
# read `headless x2` where it could name codex and agy. Render chosen:
#   ● codex  rewrite every test …  2m  41K
#     step 6 · cargo test  12s
#   ● agy  summarize the failing C…  2m  ?
#     no record found

D43 2026-10-31 [I]
  pre: a workflow run `wf_8f3a2c` launched {1 minute} ago has {6} agents started and {4} live, its agents have used {260000} tokens together, its agent `review:bugs` is reading a file, and the pane is {40} columns wide [I>V]
  trig: When the roster renders [I>V]
  resp: the run's row carries `workflow` in the type column and the run id in the task column, age and the run's summed tokens on the right, a line under it reading {6} started and {4} live, and each shown agent of the run nested beneath with the lineage prefix, and at the finish D28 rules the task column takes the recorded name when the terminal record carries one [I>V]
  why: the numbers are the interviewer's, chosen so the row and its agents fill the block without reaching the overflow D30 rules [I]
  sib: none -- the failure case is a row shape other than the one rendered, pinned by the resp
  serves: N5 N1
  touches: D12 D28 D30 D29 D39
# Phase 3, the live run row. Three candidates rendered through headRow
# at {40} columns: type `workflow` with the id as the task (recommended,
# chosen); the id alone as the type; the recorded name in the type
# column when known. Roads not taken: a bare id tells a reader who has
# never seen one nothing about the row's kind; the name is only written
# at run end and often null (rule 6: measured workflows/wf_<id>.json
# carried workflowName null), so it cannot head a live row. Render:
#   ● workflow  wf_8f3a2c         1m  260K
#     6 started · 4 live
#   └ ● review:bugs               1m  120K
#       reading src/burn.js  8s

D44 2026-10-31 [I]
  pre: a session an SDK harness drives has {2} live agents in a pane {40} columns wide [I>V]
  trig: When the roster renders [I>V]
  resp: the first body line under the header reads driven by an SDK harness, dim, present for as long as the session's records say it is externally driven, costing one row, and the agent blocks follow it unchanged [I>V]
  why: {2} agents is the interviewer's, enough to show the blocks follow the line, and {40} is the sidebar's measured width [I]
  sib: none -- the failure case is a notice elsewhere or absent, pinned by the resp
  serves: N2 N1
  touches: D13 D31 D30 D4
# Phase 3, the notice's wording and place. Three candidates rendered at
# {40} columns: one dim line under the header (recommended, chosen); an
# `sdk` tag in the header after the count; the pane's last line. Roads
# not taken: a three-letter tag carries the fact to no one who does not
# already know it; the last line is the first that overflow pushes off a
# short pane. Render:
#   subagents  2 live                  3/5
#   driven by an SDK harness
#   ● explorer                     0m  30K
#     reading src/feed.js  4s

D45 2026-10-31 [I]
  pre: a session has {3} live children, one Claude agent at {120000} tokens, one codex child at {41000} tokens burning {20000} a minute, and one agy child at {9328} tokens with no burn known, in a pane {40} columns wide [I>V]
  trig: When the roster renders [I>V]
  resp: one dim line under the header carries a segment per foreign kind present, its count, its tokens and its burn when known, reading `codex 1 · 41K · 20K/min  agy 1 · 9K`, the segments are never summed with each other or with Claude Code's agents, Claude Code's own agents get no segment because the header count and the economy screen already carry them, and the line is absent when no foreign child exists [I>V]
  why: the token figures are those of the mixed-kind path D20 rules, and {40} is the sidebar's measured width [I]
  sib: none -- the failure case is a summed or absent line, pinned by the resp
  serves: N1 N5
  touches: D19 D20 D33 D44 D30
# Phase 3, where the per-kind summaries show in the pane. Three
# candidates rendered at {40} columns: one line of foreign kinds under
# the header (recommended, chosen); none in the pane, JSON only; the
# header count split by kind. Roads not taken: JSON-only leaves the
# sidebar unable to say what codex has used in total; a split header
# carries counts alone and loses its done and failed counts at three
# kinds. Render:
#   subagents  3 live                  3/5
#   codex 1 · 41K · 20K/min  agy 1 · 9K
#   ● explorer                    3m  120K

D46 2026-10-31 [I]
  pre: an SDK harness drives a session with {3} live children, one Claude agent, one codex and one agy, in a pane {40} columns wide with room for the header, two lead lines and {2} blocks [I>V]
  trig: When the roster renders [I>V]
  resp: the dispatcher notice is the first body line and the foreign-kinds summary the second, both stand before any block, and the blocks fill what is left live-first under the shared budget, so one block fewer fits than in a session with neither line [I>V]
  why: {2} blocks is the interviewer's, the smallest pane in which both lead lines and their cost to the blocks are visible [I]
  sib: none -- superseded by D62
  serves: N2 N1 N5
  touches: D44 D45 D30 D4
# Phase 3, the rule-7 collision between D44 and D45, both claiming the
# first body line. Three candidates rendered at {40} columns: notice
# first then summary (recommended, chosen); summary first; the two joined
# on one line. Roads not taken: usage before provenance puts what the
# children cost above who is driving them; a joined line shrinks the
# notice to the `sdk` tag D44 declined and is cut at the pane's width.

D47 2026-10-31 [I>V]
  pre: a session holds a workflow run, a codex child and an agy child, under a ccr sidebar with one external pane configured [I>V]
  trig: When the user cycles the sidebar, runs `ccr doctor`, or runs `ccr resume` [I>V]
  resp: the rotation reaches economy, git, feed, subagents and the external pane in the same order with the same keys as before and only the subagents pane shows more rows, doctor reports nothing about codex or agy records, and resume ranks sessions by Claude Code cost alone with no foreign token counted [I>V]
  sib: none -- the failure case is any of the three surfaces changing, forbidden in the resp
  serves: N1 N2
  touches: D33 D19 D4 D44 D45
# Phase 3, survival of the rest of the host. Rule 6: src/sidecar.js:304
# BUILTIN_VIEWS = 4 and :433 index the rotation by position, so a pane
# that grows rows moves nothing; src/doctor.js:7-12 requires fs, path,
# os, child_process, sanitize and pane-config and nothing that reads a
# transcript or roster; src/resume.js:13-14 requires transcripts and
# burn only, both confined to ~/.claude/projects (D33's evidence).
# Options put: all three unchanged (recommended, chosen); doctor also
# reports foreign record readability; resume also counts foreign tokens.
# Roads not taken: a doctor line per foreign source widens doctor to
# files ccr never writes; resume counting foreign tokens collides with
# D19 and D33.

D48 2026-10-31 [I]
  resp: codex and agy keep writing their records in the shapes and places measured on this machine, codex under its sessions tree as dated rollout files with a cumulative token count, and agy under its brain tree as a per-step transcript with a working-directory map beside it [V]
  -> fence-assumption
  why: reopens when a release of either tool moves or reshapes those records so that the best-effort reading D16 rules leaves a child's statistics unknown while the tool itself still reports them [I]
  serves: N1
  touches: D18 D16 D21 D38
# Phase 3 boundary question, the owner's first assumption. D18 already
# reads agy fail-open and pins the measured version; this names the
# assumption the whole roster rests on, for both tools.

D49 2026-10-31 [I]
  resp: Claude Code keeps running codex and agy as shell commands, so a headless child is visible to the roster because its dispatch is a Bash tool call in the session's transcript [V]
  -> fence-assumption
  why: reopens when Claude Code gains a native route to run a headless CLI that leaves no shell command in the transcript, at which point the roster sees nothing of such children until it learns that route [I]
  serves: N1 N3
  touches: D23 D24 D25 D9
# Phase 3 boundary question, the owner's second assumption. Sits under
# D9's wider assumption that ccr can tell when it is not seeing the
# full picture: a native route would be exactly the case D9 reopens on.

D50 2026-10-31 [V]
  resp: the checklist categories usability, security beyond the trust boundary, ops burden, availability, lifecycle and compliance are declined for this run, the owner's words being that they are okay without reviewing those; reliability, diagnosability, evolvability and performance were selected and are walked one at a time [V]
  -> fence-declined
  serves: N1
  touches: D36 D18 D48
# Phase 3¼ triage, the sweep's one multi-select. Provenance: checklist
# categories from needs.md, not derived from anything the owner said.
# The interviewer's note at the decline: security past D36 is carried by
# D36, D37 and D33's confinement evidence; ops burden by D18's fail-open
# reading and D48's reopening condition.

D51 2026-10-31 [I>V]
  pre: a codex child's rollout file is being written while ccr ticks, and its last line is cut mid-JSON at the moment of the read [I>V]
  trig: When the roster fills the codex child's statistics [I>V]
  resp: the cut line is skipped the way malformed Claude Code lines already are, the row carries the newest complete record's tokens and step, the next tick picks up the finished line, and ccr never writes to, locks or otherwise touches the foreign file [I>V]
  sib: none -- the failure case is a write or lock on the foreign file, forbidden in the resp
  serves: N1
  touches: D16 D18 D36 D26
# Phase 3¼, reliability (checklist category, not derived from anything
# the owner said). Rule 6: src/transcripts.js:7 "Tolerant of malformed
# lines (skipped)" is the existing rule for Claude Code records, and the
# same file's header says it NEVER writes to ~/.claude; the ruling
# extends both to foreign records. Options put: the last complete
# line's figures (recommended, chosen); statistics unknown until the
# file is whole; already covered. Roads not taken: whole-file-or-nothing
# flickers on every step boundary.

D52 2026-10-31 [I]
  pre: an agy child's row has shown `?` for tokens for {10 minutes} while the tool is plainly running, and the agy channel appears under `--debug` as readable false [I>V]
  trig: When a script runs `ccr subagents --debug` [I>V]
  resp: the agy channel entry carries a `reason` word naming the step of the lookup that stopped, one of `no-map-entry`, `outside-window`, `unparsed` and `missing`, a readable channel carries no reason, the pane is unchanged, and the same words serve a codex channel [I>V]
  why: {10 minutes} is the interviewer's, long past any step boundary, so the blank is a fault and not a lag [I]
  sib: none -- superseded by D58
  serves: N3 N1
  touches: D39 D38 D18 D26 D31
# Phase 3¼, diagnosability (checklist category, not derived from
# anything the owner said). The four words follow D18's lookup in
# order: the directory map has no entry; the mapped conversation's first
# step falls outside the dispatch window (D38); the file is present but
# not in the measured shape; the file is gone. Options put: a reason
# word on the channel entry (recommended, chosen); D39 is enough; the
# pane says why. Roads not taken: readable false alone leaves the
# operator reading the vendor's files; a reason in the pane spends the
# row D26 gives to the last step.

D53 2026-10-31 [I>V]
  pre: a newer agy release moves the per-step token fields in its transcript, and the installed ccr is unchanged [I>V]
  trig: When the roster fills the agy child's statistics [I>V]
  resp: the row's tokens read `?` and its age still renders from Claude Code's own dispatch record, the channel's reason under `--debug` is `unparsed`, and every codex and agy channel entry also carries the tool version ccr's reading was measured against, `measured 1.4.8` for agy, so an installed version beside it says drift without a guess [I>V]
  sib: none -- the failure case is a figure guessed from a drifted record, forbidden by D16
  serves: N1 N3
  touches: D18 D48 D52 D16 D21
# Phase 3¼, evolvability (checklist category, not derived from anything
# the owner said). Options put: `?` plus `unparsed` plus the measured
# version (recommended, chosen); confirm D18, D48 and D52 cover it; ccr
# learns the field at runtime. Roads not taken: no version anywhere
# leaves drift and fault indistinguishable; a runtime field hunt sums
# things that are not tokens. The measured codex version is unknown on
# this machine (codex is not installed here); the entry carries
# whatever version the reading is measured against when it is.

D54 2026-10-31 [I]
  pre: a session holds {4} workflow runs totalling {120} agents, a codex child whose rollout file has grown to {50 MB}, and an agy child, and the sidebar ticks once a {second} [I>V]
  trig: When the roster ticks [I>V]
  resp: each foreign record is read only when its size or modification time changed since the last tick and a large file is read from its tail, the pane redraws every tick regardless, a child whose file could not be read in time keeps its last figures and ages, and the economy and git panes draw no slower than in a session with no such children [I>V]
  why: the sizes are the interviewer's, chosen past anything seen on this machine so that the ruling is tested at its edge rather than its norm [I]
  sib: none -- the failure case is a tick that waits on a foreign file, forbidden in the resp
  serves: N1 N5
  touches: D51 D16 D18 D26 D47
# Phase 3¼, performance (checklist category, not derived from anything
# the owner said). Tail reading is sound for codex because its rollout
# records carry a cumulative token_count (measured 2026-10-30 from the
# published schema; codex is not installed here); for agy the per-step
# records must be summed, so the tail read is from the last position
# read, not from the end. Options put: never wait on a foreign file,
# stale beats slow (recommended, chosen); whole files each tick with a
# size cap; already covered by the roster's fail-open rule. Roads not
# taken: a size cap blanks a long codex run at the cap; the existing
# rule says a flood never wedges the pane but not that a large file is
# never re-read.

D55 2026-10-31 [V]
  resp: three things tools of this kind commonly carry are declined for this run, a way to mark a dispatched command as not a child, an export of the per-child figures at session end, and a bell when a child fails [V]
  -> fence-declined
  serves: N1
  touches: D23 D24 D28
# Phase 3¼ closing domain question; provenance the interviewer's own
# priors, named as such. Roads not taken: the export would be a writer
# and a new behavior area; ignoring a child reopens D23 and D24.

D56 2026-10-31 [I>V] amends D18
  resp: to find an `agy -p` child's conversation ccr lists the conversations under Antigravity's brain tree and takes the one whose first step falls inside the child's dispatch window, trying the directory map's entry first as a hint and never as the answer, with every other part of D18 unchanged [I>V]
  -> structural
  serves: N1
  touches: D18 D38 D27 D54
# Phase 3½ objection 1, accepted. Rule 6: ~/.gemini/antigravity-cli/brain
# listed 2026-10-31 holds four conversation directories, each with a
# transcript whose first line carries created_at, so a scan by window
# needs no map. The listing is read under D54's change rule, by mtime.
# Options put: find by window with the map as a hint (recommended,
# chosen); reject, the map is the vendor's answer; scan only after a
# refusal. Roads not taken: the map alone hides a conversation that
# exists; a scan only on refusal is the same result on two paths.

D57 2026-10-31 [I] amends D38
  pre: two Claude Code sessions run in one working directory, session A dispatches `agy -p` at {10:00:00} and session B at {10:00:20}, and the directory map names B's conversation only [I>V]
  trig: When session A's roster fills its agy child's statistics [I>V]
  resp: A finds its own conversation, the one whose first step falls inside A's dispatch window, and shows its tokens and steps, B's conversation is refused as before because its first step falls outside A's window, and neither session ever shows the other's figures [I>V]
  why: the times are those of D38, kept so the two rulings read against the same case [I]
  sib: none -- the failure case is a borrowed conversation, forbidden in the resp
  serves: N1 N3
  touches: D38 D56 D27
# The isolation case re-read under D56: the refusal stands, the blank
# does not.

D58 2026-10-31 [I] amends D52
  pre: an agy child's row has shown `?` for tokens for {10 minutes} while the tool is plainly running [I>V]
  trig: When a script runs `ccr subagents --debug` [I>V]
  resp: the channel's `reason` is one of `no-conversation-in-window`, `unparsed` and `missing`, the word `no-map-entry` is gone because the map no longer decides, and `outside-window` is folded into `no-conversation-in-window` because a refused conversation and no conversation are now the same finding [I>V]
  why: {10 minutes} is the time D52 used, kept so the two rulings read against the same case [I]
  sib: none -- the failure case is a readable entry carrying a reason, forbidden in the resp
  serves: N3
  spread: An unreadable foreign channel names the step of the lookup that stopped
  touches: D52 D56 D57
# The reason words re-read under D56.

D59 2026-10-31 [V] ratifies D45
  resp: the foreign-kinds summary line stands with its burn figure, because the one-meaning rule of D32 governs the economy screen, the status line, the burn model and `ccr economy --json` as D33 lists them, and the roster is none of these: every foreign figure on it is labelled with its kind and never summed with Claude Code's [V]
  serves: N1 N5
  touches: D45 D32 D33 D19
# Phase 3½ objection 2, rejected. The objection: D45 puts a foreign
# burn rate on the pane in the same unit and style as the Claude figures
# below it, against D32's one-meaning why. Options put: reject, the
# roster is not the economy surface (recommended, chosen); drop burn
# from the line and keep tokens; drop the line. Roads not taken: a line
# without burn hides the one figure that says whether a codex child is
# still working; dropping the line is the option D45 declined. This
# entry also clarifies D32: its one-meaning rule names the surfaces
# D33 lists, not every pane.

D60 2026-10-31 [I>V] amends D22
  pre: a session has dispatched one `codex exec` in the foreground, which Claude Code's shell tool killed at its timeout, and one `agy -p` in the background, whose tool result returned at once with a task id [I>V]
  trig: When the roster reads the session's transcript [I>V]
  resp: the foreground child reads failed with `timed out` as its last line, the background child stays live past its tool result and finishes only when the transcript records the task's completion, read best-effort in the manner of D16 with exit {0} as done and anything else as failed, and a background child whose completion is never recorded ages under D26 until it retires on the upstream clock [I>V]
  sib: none -- the failure case is a background child read done at its start, declined in Roads not taken
  serves: N1
  touches: D22 D16 D26 D37 D28
# Phase 3½ objection 3, accepted. Premise: the shell tool's own contract
# on this machine, a foreground command is killed at its timeout ({2
# minutes} by default, {10} at most) and a background one returns a task
# id and completes later; verified from the tool's definition as the
# session sees it. Options put: background on the notification and
# foreground on the result (recommended, chosen); reject, the user's
# problem; timeout only. Roads not taken: reading a background child
# done at its tool result marks it done at the moment it started.

D61 2026-10-31 [I]
  resp: the record Claude Code writes into the session's transcript when a background shell task completes carries the task's exit status in a shape the roster can read [V]
  -> fence-assumption
  why: reopens when a background dispatch is measured on this machine and the completion record is found to carry no exit status, or none the roster can tie to the dispatch, at which point a background child can only ever retire on the clock [I]
  serves: N1
  touches: D60 D9
# Rule 6: no background completion record was found in this machine's
# transcripts on 2026-10-31 (52 transcripts mention run_in_background,
# all in tool descriptions, none holds a completion record), so the
# shape is unmeasured and D60 stands on this assumption.

D62 2026-10-31 [I] amends D46
  pre: an SDK harness drives a session with one codex child, in the smallest pane, which holds the header and {1} block [I>V]
  trig: When the roster renders [I>V]
  resp: the codex child's block is shown, the summary line gives way first and then the notice, so that at least one block is always visible when a child exists, and the overflow line counts what the lead lines displaced by name as it already does for agents [I>V]
  why: {1} block is the pane's floor, four rows of chrome and two per block measured in the renderer [I]
  sib: none -- the failure case is a pane with lead lines and no block, declined in Roads not taken
  serves: N1 N5 N2
  touches: D46 D44 D45 D30
# Phase 3½ objection 4, accepted. Premise: src/render/subagents.js
# CHROME_ROWS 4 and ROWS_PER_BLOCK 2. Options put: at least one block
# always (recommended, chosen); reject, the lead lines are the picture;
# fold the lead lines into the header at that size. Roads not taken: a
# pane with no child in it is the picture the roster exists to show;
# folding into the header brings back the tags D44 and D45 declined.

D63 2026-10-31 [V] ratifies D42
  resp: the prompt as dispatched stands in the head row and the JSON under the one rule D36 gives every string, with no masking of secrets, because the same text is already on the feed pane as the shell command itself and a redaction rule, if ever wanted, belongs to every pane at once and not to this run [V]
  serves: N1 N3
  touches: D42 D36 D47
# Phase 3½ objection 5, rejected. Premise verified: src/subagents.js:109
# already surfaces a Claude agent's latest tool argument, and the feed
# pane shows every shell command. Options put: reject, one rule for all
# of it (recommended, chosen); mask key-shaped runs in foreign prompts
# only; mask them everywhere. Roads not taken: masking in one pane
# treats a codex prompt differently from the same text on the feed;
# masking everywhere is a new behavior area for every pane.

D64 2026-10-31 [I]
  resp: a `claude -p` run writes its own transcript under Claude Code's projects tree, and the roster can tell that transcript apart from an interactive session started in the same directory at the same time [V]
  -> fence-assumption
  why: reopens when a `claude -p` run is measured on this machine and writes no transcript, or one the roster cannot tell from an interactive session's, at which point the child D25 plans for can carry no statistics and reads like an agy child with no record found [I]
  serves: N1
  touches: D25 D16 D26 D49
# Phase 3½ objection 6, accepted as a named assumption. Rule 6: no
# print-mode run exists in this machine's records on 2026-10-31; every
# transcript's entrypoint is `cli` or `sdk-cli`. Options put: fence it
# (recommended, chosen); measure now with one `claude -p` run; reject.
# The build measures before it reads.

D65 2026-10-31 [I>V] amends D23
  pre: a session's transcript holds the shell commands `cd ~/proj && agy -p "summarize the failing CI lane"`, `FOO=1 codex exec "rewrite the tests"`, `npx codex exec "lint"`, `timeout 600 agy -p "plan"`, and `echo "try agy -p later"` [I>V]
  trig: When the roster reads the transcript [I>V]
  resp: the first four each yield a headless child, because a child is counted when any simple command in the line, after `&&`, `;`, a pipe, an environment prefix, `timeout`, `npx` or a leading `cd`, is the tool with a prompt, and the fifth yields none, because a tool word inside a quoted string or a comment is not a command and D24 holds [I>V]
  sib: D24
  serves: N1
  touches: D23 D24 D25 D36 D42
# Phase 3½ objection 7, accepted. The objection: real dispatches rarely
# begin with the tool word. Options put: any simple command in the line
# (recommended, chosen); first word only; `cd` and environment prefixes
# only. Roads not taken: first-word-only is predictable and misses most
# real dispatches; two wrappers only leaves `npx` and `timeout` out for
# no reason a reader could name.

D66 2026-10-31 [I] amends D27
  pre: one session has run `agy -p "plan"` twice, {2 seconds} apart, and Antigravity's brain tree holds two conversations whose first steps follow the two dispatches [I>V]
  trig: When the roster fills the two children's statistics [I>V]
  resp: dispatches claim conversations in start order, the earlier dispatch takes the earliest conversation whose first step follows it and the later dispatch takes the next, a conversation is never claimed twice, and when there are more dispatches than conversations the unmatched dispatch reads no record found, and the same rule serves two codex dispatches and their rollout files [I>V]
  why: {2 seconds} is the interviewer's, inside any window and outside any clock jitter, so the order of starts is the only fact that can decide [I]
  sib: none -- the failure case is one conversation claimed twice, forbidden in the resp
  serves: N1 N3
  touches: D27 D56 D57 D26
# Phase 3½ objection 8, accepted. The objection: D27's `ambiguous` has
# no definition once D56 makes a live dispatch's window open-ended.
# Options put: claim in start order, each at most once (recommended,
# chosen); nearest start with a one-second tie rule; nearest start,
# never blank. Roads not taken: a tie rule keeps an undefined blank; a
# shared claim shows the same tokens on two rows.

D67 2026-10-31 [V] ratifies D43
  resp: the workflow row keeps the run's summed tokens on its right side, above the agents nested under it, because the lineage prefix already marks those rows as the run's own and a parent's total above its children is how a tree reads [V]
  serves: N5 N1
  touches: D43 D12 D30
# Phase 3½ objection 9, rejected. The objection: a reader summing the
# token column double-counts the run. Options put: reject, the prefix
# says parent (recommended, chosen); age only on the run row with the
# total on the line beneath; the run's own overhead only. Roads not
# taken: moving the total off the row hides it from the one column a
# reader scans; the overhead is a number no record carries. Phase 3½
# closed here at the owner's word, nine objections put: five accepted
# (D56-D58, D60-D62, D65, D66), three rejected (D59, D63, D67), one
# fenced (D64).

D68 2026-10-31 [V]
  resp: the fence is confirmed as read back at the fence readback, six named assumptions, two deferrals and four declines, and no entry keeps a writer: the roster never writes, the assumptions bound reads, and the one writer ever named, a session-end export, is declined outright under D55 [V]
  -> boundary
  serves: N1
  touches: D9 D15 D48 D49 D61 D64 D21 D41 D34 D35 D50 D55
# Phase 4, the fence readback and the writers check, entry by entry,
# confirmed in one answer: "Yes, the fence reads right and no entry
# keeps a writer."

D69 2026-10-31 [V]
  resp: the readback closes with the corpus confirmed complete as read back, five feature files and about thirty-six scenarios from the triggered rulings, the fence as D68 confirmed it, and the needs landing as read, and with no protocol critique: nothing missing from the corpus, nothing that should have been asked [V]
  -> boundary
  serves: N1 N2 N3 N5
  touches: D68 D5 D6 D7
# Phase 5, the two sweep questions, corpus then protocol, both answered
# "nothing". Run record: assumptions surfaced, Phase 3: {2} (D48, D49);
# Phase 3¼: {0}; protocol critiques: {0}.

D70 2026-10-31 [V] ratifies D11
  resp: the interviewer's numbers and conditions in D11 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D11
# Phase 5 readback: "Yes, all thirty stand as written." One ratifying
# entry per target, D70 through D97, so that each chain's provenance
# clears on its own.

D71 2026-10-31 [V] ratifies D12
  resp: the interviewer's numbers and conditions in D12 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D12

D72 2026-10-31 [V] ratifies D13
  resp: the interviewer's numbers and conditions in D13 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D13

D73 2026-10-31 [V] ratifies D15
  resp: the interviewer's numbers and conditions in D15 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D15

D74 2026-10-31 [V] ratifies D16
  resp: the interviewer's numbers and conditions in D16 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D16

D75 2026-10-31 [V] ratifies D17
  resp: the interviewer's numbers and conditions in D17 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D17

D76 2026-10-31 [V] ratifies D20
  resp: the interviewer's numbers and conditions in D20 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D20

D77 2026-10-31 [V] ratifies D22
  resp: the interviewer's numbers and conditions in D22 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D22

D78 2026-10-31 [V] ratifies D26
  resp: the interviewer's numbers and conditions in D26 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D26

D79 2026-10-31 [V] ratifies D27
  resp: the interviewer's numbers and conditions in D27 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D27

D80 2026-10-31 [V] ratifies D28
  resp: the interviewer's numbers and conditions in D28 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D28

D81 2026-10-31 [V] ratifies D29
  resp: the interviewer's numbers and conditions in D29 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D29

D82 2026-10-31 [V] ratifies D30
  resp: the interviewer's numbers and conditions in D30 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D30

D83 2026-10-31 [V] ratifies D36
  resp: the interviewer's numbers and conditions in D36 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D36

D84 2026-10-31 [V] ratifies D38
  resp: the interviewer's numbers and conditions in D38 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D38

D85 2026-10-31 [V] ratifies D40
  resp: the interviewer's numbers and conditions in D40 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D40

D86 2026-10-31 [V] ratifies D44
  resp: the interviewer's numbers and conditions in D44 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D44

D87 2026-10-31 [V] ratifies D46
  resp: the interviewer's numbers and conditions in D46 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D46

D88 2026-10-31 [V] ratifies D48
  resp: the interviewer's numbers and conditions in D48 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D48

D89 2026-10-31 [V] ratifies D49
  resp: the interviewer's numbers and conditions in D49 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D49

D90 2026-10-31 [V] ratifies D52
  resp: the interviewer's numbers and conditions in D52 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D52

D91 2026-10-31 [V] ratifies D54
  resp: the interviewer's numbers and conditions in D54 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D54

D92 2026-10-31 [V] ratifies D57
  resp: the interviewer's numbers and conditions in D57 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D57

D93 2026-10-31 [V] ratifies D58
  resp: the interviewer's numbers and conditions in D58 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D58

D94 2026-10-31 [V] ratifies D61
  resp: the interviewer's numbers and conditions in D61 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D61

D95 2026-10-31 [V] ratifies D62
  resp: the interviewer's numbers and conditions in D62 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D62

D96 2026-10-31 [V] ratifies D64
  resp: the interviewer's numbers and conditions in D64 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D64

D97 2026-10-31 [V] ratifies D66
  resp: the interviewer's numbers and conditions in D66 stand as written, read back at Phase five with the twenty-seven others and taken without objection [V]
  serves: N1
  touches: D66

D98 2026-10-31 [V]
  resp: ccr's development and runtime dependencies are the latest stable releases, with no exception clause, and the TypeScript hold at `5.9` from the `0.7.0` toolchain commit is lifted by the build that follows this run [V]
  -> means N1
  why: the owner's preference, "we should definitely move to latest", with no need under it, recorded as such [V]
  serves: N1
  touches: none
# Phase 5½, the one elective. Rule 7 found a collision with the 0.7.0
# toolchain commit (2e1ccaa: TypeScript 7.0.2 was a verified break,
# 1,519 errors). Rule 6, re-measured 2026-10-31 on a scratch copy of
# HEAD: the root is 40 step files importing the registry class as a type
# through `export =`, which the Go compiler refuses; pointing them at the
# exported `Registry` typedef leaves 7 errors (a `keyof` of a value in
# src/render/pane.js:68, five null narrowings past a local fail() in
# test/gherkin.js), and the same tree still type-checks clean under 5.9.
# So the hold is lifted and the move is build work under this ruling.
# Options put: latest stable with a verified-break exception; latest
# stable, no exceptions (chosen); runtime only. Roads not taken: an
# exception clause kept for a break that no longer measures as one.

D99 2026-10-31 [V]
  resp: this run's DESIGN.md and USER-NEEDS.md take the canonical names beside the feature files, written fresh against this docket, and the pre-docket pair from the subagent-views run of `2026-08-23` are archived unchanged as `DESIGN-subagent-views-2026-08-23.md` and `USER-NEEDS-subagent-views-2026-08-23.md` in the same directory, each new document opening with a pointer to its archived predecessor [V]
  -> structural
  serves: N1
  touches: none
# The rule-6 collision the output contract names: a pre-existing
# DESIGN.md at the canonical path. Options put: this run takes the
# names and the earlier docs are archived dated (recommended, chosen);
# merge and renumber this run's needs; adopt the earlier docs as seed
# and back-fill the docket. Roads not taken: a merge leaves the old
# ruled tags citing ids the docket does not hold; a back-fill is the
# most work before any feature file. Evidence: docketry lint on
# 2026-10-31 reported design-cites-missing for N7, N9, N11, N12, N14
# and need-not-in-ledger for N1 to N4.

D100 2026-10-31 [V] ratifies D18
  resp: the Antigravity reading D18 rules stands as the owner accepted it, "if you think this is safe, and unlikely to break", and as D56 later amended it on the owner's acceptance of objection one [V]
  serves: N1
  touches: D18 D56

D101 2026-10-31 [V] ratifies D60
  resp: the finish rule D60 writes over D22 stands as the owner accepted it at objection three, background children on the completion record and foreground on the tool result [V]
  serves: N1
  touches: D60 D22

D102 2026-10-31 [V] ratifies D56
  resp: the window lookup D56 writes over D18 stands as the owner accepted it at objection one, the map a hint and never the answer [V]
  serves: N1
  touches: D56 D18 D100

# ---------------------------------------------------------------------------
# THE BACKPORT, opened 2026-12-01 on the owner's instruction ("Transcribe the
# record"). Every entry from D103 on transcribes a ruling ccr already carried
# before this docket existed: a feature file's own header and scenarios, the
# fence, docs/PANE-CONTRACT.md's ruling log, SPEC.md's acceptance criteria, the
# archived subagent-views documents. Nothing below is a new decision. Each
# entry is dated the day it was written here, because the docket is append-only
# and its dates never decrease; the date the ruling was made is in the note
# under it. Provenance is honest to the record: [V] where the owner's words are
# quoted in it, [I>V] where the record says the owner confirmed what an agent
# drafted, [I] where it shows no ratification. The owner ratifies the
# transcription by chain; a disputed line becomes a dated correction.
# ---------------------------------------------------------------------------

N6 2026-12-01 [I] user 4
  need: When I have several ccr instances up at once, I need each one's sidebar to say which repository it is sitting in and what state that repository is in, so that a glance at a tab tells me where I am and what is finished or in flight. [I]
# The git pane's need, scoped 2026-08-04 and confirmed by the owner that day
# (features/OUT-OF-SCOPE.md, "The git pane"). The owner's words, quoted in the
# fence: "i have several ccr going at one time and the tabs on my terminal app
# only show the instance name, not the repo so i can't tell where i'm at when
# i have up to 6 tabs going." The need sentence is the transcriber's
# paraphrase; the weight is a guess.

D103 2026-12-01 [I>V]
  pre: ccr was launched in a repository with a branch checked out [I>V]
  trig: When the git pane renders [I>V]
  resp: its identity line names the repository the session is working in and the branch; when the session has moved to another repository the pane names that one as current and keeps the launch repository shown beside it [I>V]
  sib: D105
  serves: N6
  touches: none
# git-repo-identity.feature, scoped 2026-08-04 and confirmed by the owner.
# The fence's road not taken: "follows the session, launch repo pinned".

D104 2026-12-01 [I>V]
  pre: the repository has no branch checked out [I>V]
  trig: When the git pane renders [I>V]
  resp: the pane names the repository and shows "detached" where a branch name would be [I>V]
  sib: none -- an edge world of D103, ruled as its own wanted answer
  serves: N6
  touches: D103

D105 2026-12-01 [I>V] !
  pre: no git repository contains the directory ccr was launched in [I>V]
  trig: When the git pane renders [I>V]
  resp: the pane shows "not a git repository" and no branch name [I>V]
  serves: N6
  touches: D103

D106 2026-12-01 [I>V]
  pre: ccr was launched in a bare repository [V]
  trig: When the git pane renders [I>V]
  resp: the pane names the repository and shows "bare repository" where a branch name would be; it never calls a bare repository "not a git repository" [V]
  sib: none -- an edge world of D103, ruled as its own wanted answer
  serves: N6
  touches: D103 D105
# Added 2026-08-05 on the owner's ruling, recorded in the feature file: the
# build had shipped a bare repo as "not a git repository"; it is a
# repository, and "bare", not "empty", is the true word.

D107 2026-12-01 [I>V]
  pre: the repository or branch name is longer than the pane is wide [I>V]
  trig: When the git pane renders [I>V]
  resp: the identity line is shortened to fit, still on one row and within the pane's width, and never wraps [I>V]
  sib: none -- an edge world of D103, ruled as its own wanted answer
  serves: N6
  touches: D103
# The fence defers the truncation arithmetic to the build; the contract
# pins the observable only.

D108 2026-12-01 [I>V]
  pre: the repository has staged, modified and untracked files [I>V]
  trig: When the git pane renders [I>V]
  resp: the working-tree section counts the changes and lists each file with a mark for its state, staged, modified or untracked [I>V]
  sib: D110
  serves: N6
  touches: none
# git-working-tree.feature, scoped 2026-08-04. The fence's road not taken:
# "counts plus a flat file list".

D109 2026-12-01 [I>V]
  pre: the repository has nothing staged, modified or untracked [I>V]
  trig: When the git pane renders [I>V]
  resp: the pane says "clean" and lists no file paths, never an empty list [I>V]
  sib: none -- an edge world of D108, ruled as its own wanted answer
  serves: N6
  touches: D108

D110 2026-12-01 [I>V] !
  pre: the repository has more changed files than the pane has file rows [I>V]
  trig: When the git pane renders [I>V]
  resp: the list is cut at the rows available, the remainder is counted as so many more, and the commit graph is still drawn below it [I>V]
  serves: N6
  touches: D108

D111 2026-12-01 [I>V]
  pre: the repository is part-way through a rebase and has a conflicted file [I>V]
  trig: When the git pane renders [I>V]
  resp: the pane says "rebase in progress" and the conflicted file carries its own mark [I>V]
  sib: none -- an edge world of D108, ruled as its own wanted answer
  serves: N6
  touches: D108

D112 2026-12-01 [I>V]
  pre: a changed file's path is longer than the pane is wide [I>V]
  trig: When the git pane renders [I>V]
  resp: the file row stays within the pane's width and keeps the end of the path, the file name [I>V]
  sib: none -- an edge world of D108, ruled as its own wanted answer
  serves: N6
  touches: D108

D113 2026-12-01 [V]
  pre: the branch has commits, with or without a merged side branch [V]
  trig: When the git pane renders [V]
  resp: recent history is drawn as a multi-lane graph, newest commit first, each row a short hash, a subject and a relative age, and a merge joins its lanes [V]
  sib: D114
  serves: N6
  touches: none
# git-commit-graph.feature, scoped 2026-08-04. The owner chose the multi-lane
# graph against a rendered mockup: "matching the many IDE out there and their
# git graph views (or a semblance since this is ascii art) would make it more
# comfortable for devs that are used to having that at their fingertips."
# Roads not taken, in the fence: a flat list, a single-lane spine, a list plus
# a state header.

D114 2026-12-01 [I>V] !
  pre: the history has more concurrent branches than the pane has room for lanes [I>V]
  trig: When the git pane renders [I>V]
  resp: the lanes that fit are drawn and the rest are counted as so many more branches, never dropped in silence [I>V]
  serves: N6
  touches: D113
# The fence: the multi-lane choice is why this scenario exists.

D115 2026-12-01 [I>V]
  pre: the repository has no commits [I>V]
  trig: When the git pane renders [I>V]
  resp: the pane says "no commits yet" and draws no lanes [I>V]
  sib: none -- an edge world of D113, ruled as its own wanted answer
  serves: N6
  touches: D113

D116 2026-12-01 [I>V]
  pre: the newest commit's subject is longer than the pane is wide [I>V]
  trig: When the git pane renders [I>V]
  resp: the commit row is shortened to fit within the pane's width [I>V]
  sib: none -- an edge world of D113, ruled as its own wanted answer
  serves: N6
  touches: D113

D117 2026-12-01 [I>V]
  pre: the git pane is showing a repository [I>V]
  trig: When the git pane renders, any number of times [I>V]
  resp: no file in the repository is created, changed or deleted, and the pane holds no capability to run a command [I>V]
  sib: none -- the entry is itself a refusal, with no further failure case stated
  serves: N6
  touches: none
# git-pane-safety.feature, scoped 2026-08-04. The fence, Excluded by decision,
# in the owner's words: view only, "Since the agent is so good at git cli
# operations, a view only is fine."

D118 2026-12-01 [I>V]
  pre: a commit subject or the checked-out branch name carries a terminal escape sequence [I>V]
  trig: When the git pane renders [I>V]
  resp: no escape sequence taken from that text reaches the terminal, and its printable characters are shown as plain text [I>V]
  sib: none -- the entry is itself the failure case, hostile text, ruled
  serves: N6
  touches: none
# A repository is not trusted input (the feature file's header).

D119 2026-12-01 [I>V]
  pre: the repository's git data cannot be read [I>V]
  trig: When the git pane renders [I>V]
  resp: the pane says "git data unavailable" and cycling still reaches the economy panel [I>V]
  sib: none -- the entry is itself the failure case, unreadable data, ruled
  serves: N6
  touches: none

D120 2026-12-01 [I>V]
  pre: the repository's directory is deleted while the pane is showing it [I>V]
  trig: When the git pane redraws [I>V]
  resp: the pane says "not a git repository" and the sidebar goes on redrawing on its next tick [I>V]
  sib: none -- an edge world of D119, ruled as its own wanted answer
  serves: N6
  touches: D119

D121 2026-12-01 [V]
  pre: the sidebar is showing the economy panel [V]
  trig: When the view is cycled [V]
  resp: the git pane is reached as an extra view, and cycling onward comes back to the economy panel showing the meters it showed before [V]
  sib: none -- the feature file states no failure case for it
  serves: N6
  touches: none
# git-pane-placement.feature. Settled before the 2026-08-04 interview began,
# in the fence: the pane is an extra view cycled alongside the economy panel,
# never a replacement for it.

D122 2026-12-01 [I>V]
  pre: several ccr instances are running in different repositories [I>V]
  trig: When each instance's git pane renders [I>V]
  resp: each pane names the repository of its own instance [I>V]
  sib: D123
  serves: N6
  touches: none

D123 2026-12-01 [I>V] !
  pre: two ccr instances are running in different repositories [I>V]
  trig: When files change in one repository [I>V]
  resp: the other instance's pane shows what it showed before; one instance's changes never reach another's pane [I>V]
  serves: N6
  touches: D122

D124 2026-12-01 [I]
  pre: the plan's own percentage meter moved over a stretch of minutes on one model [I]
  trig: When the burn rate is computed [I]
  resp: the rate is percent per minute from that meter, the minutes left follow from it, and nothing depends on the plan's absolute token cap [I]
  sib: D125
  serves: N7
  touches: none
# burn-rate.feature, June 2026, before any scope interview. features/README.md
# gives its origin as a gap analysis (Gaps one to three) and a backtest. No
# ratification is on record for the entries from this file.

D125 2026-12-01 [I] !
  pre: the sample buffer holds samples from a model used earlier and then samples from the active model [I]
  trig: When the burn rate is computed [I]
  resp: only the active model's tail is used, and the result is flagged as having switched models [I]
  serves: N7
  touches: D124

D126 2026-12-01 [I]
  pre: the session has a five-hour window and may have a weekly one [I]
  trig: When the time to the limit is computed [I]
  resp: each window present has its own burn rate and minutes left, the reported time is the smaller horizon, and that window is named as the binding one; a missing weekly meter does not blank the screen [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none

D127 2026-12-01 [I]
  pre: clearing would sharply reduce the projected burn [I]
  trig: When the clear return is computed [I]
  resp: the minutes bought are capped at the nearest reset across both windows [I]
  sib: D128
  serves: N7
  touches: none

D128 2026-12-01 [I] !
  pre: the calibrated context-to-burn line extrapolates below zero at the baseline [I]
  trig: When the clear return is computed [I]
  resp: the projected burn after clearing is floored to a realistic minimum and the minutes bought never exceed the reset horizon [I]
  serves: N7
  touches: D127

D129 2026-12-01 [I]
  pre: the live status reports a context window size [I]
  trig: When the working context is normalized to a share of the window [I]
  resp: the live reported size is used, never a smaller guessed tier [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none

D130 2026-12-01 [I]
  pre: a historical transcript carries no live window size [I]
  trig: When its window is inferred [I]
  resp: the inferred window is a best-effort lower bound from the model id and the largest context observed [I]
  sib: none -- an edge world of D129, ruled as its own wanted answer
  serves: N7
  touches: D129

D131 2026-12-01 [I]
  pre: the meter series is bursty [I]
  trig: When the rate is tracked across the series [I]
  resp: the smoothed rate moves far less from step to step than the raw last-interval slope [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none
# Chosen by backtest (the feature file's own section comment).

D132 2026-12-01 [I]
  pre: a reset time arrives as epoch seconds or as an ISO string [I]
  trig: When the time to reset is computed [I]
  resp: either form yields a finite duration [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none

D133 2026-12-01 [I]
  pre: a subscription session with its windows and live context [I]
  trig: When the economy screen renders [I]
  resp: the most prominent line is the time remaining until the binding limit, read as budget left, and no percentage-per-minute rate is the headline [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none
# economy.feature, June 2026. features/README.md gives its origin as a
# readability review; the R and I codes in the file's comments are that
# review's, not this docket's.

D134 2026-12-01 [I]
  pre: the projected context after clearing is well below the live context [I]
  trig: When the economy screen renders [I]
  resp: the clear line says how many more minutes clearing now would buy and shows the context drop, in words that need no jargon [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none

D135 2026-12-01 [I]
  pre: the live context is already near the baseline [I]
  trig: When the economy screen renders [I]
  resp: the clear line says there is little to gain from clearing [I]
  sib: none -- an edge world of D134, ruled as its own wanted answer
  serves: N7
  touches: D134

D136 2026-12-01 [I]
  trig: When the economy screen renders [I]
  resp: each meter appears exactly once, percentages are labelled as used and time figures as left or until, and cache reading is named with a self-evident word [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none

D137 2026-12-01 [I]
  pre: a window is barely used, so its time to exhaust is very large [I]
  trig: When the economy screen renders [I]
  resp: the meter bars of every window start in the same column [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none

D138 2026-12-01 [I]
  pre: the pane is narrower than the widest row [I]
  trig: When the economy screen renders [I]
  resp: every line fits the pane and nothing the screen chose to show is dropped by the edge: the reset time moves under its row, the verdict stays when the hero line will not fit, and the label column narrows before any meter or figure is touched [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none
# Reported from Windows Terminal, quoted in the feature file: "ccr doesn't
# display how long before it resets — just the projected time and the bar + %".

D139 2026-12-01 [I]
  pre: the pane is wide enough for the row [I]
  trig: When the economy screen renders [I]
  resp: the reset time stays on the meter's own row [I]
  sib: none -- an edge world of D138, ruled as its own wanted answer
  serves: N7
  touches: D138

D140 2026-12-01 [I]
  trig: When the economy screen renders [I]
  resp: the binding window is marked as the wall, and a weekly bucket scoped to one model is shown as its own meter [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none

D141 2026-12-01 [I]
  pre: the plan exposes only one bucket [I]
  trig: When the economy screen renders [I]
  resp: the screen renders without error and shows that one meter once [I]
  sib: none -- an edge world of D140, ruled as its own wanted answer
  serves: N7
  touches: D140

D142 2026-12-01 [I]
  trig: When the economy screen renders [I]
  resp: the default theme uses plain language, and the classic-rock vocabulary appears only when the mary interface is enabled [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none

D143 2026-12-01 [I>V]
  pre: a window's raw used percentage has a fractional part [I>V]
  trig: When the economy screen renders [I>V]
  resp: the meter shows the floored whole number that Claude's own usage screen shows, never a decimal [I>V]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none
# Ruled by the owner at 0.6.2, per the feature file: the extra decimal 0.5 had
# shown in the critical zone was withdrawn because it cost the narrow sidebar
# its reset time. The owner's words are not quoted in the record.

D144 2026-12-01 [I]
  pre: the snapshot behind the figures was captured minutes ago [I]
  trig: When the economy screen renders [I]
  resp: the used figure is dimmed so it reads as last known, never blanked [I]
  sib: D145
  serves: N7
  touches: none

D145 2026-12-01 [I] !
  pre: the snapshot is fresh [I]
  trig: When the economy screen renders [I]
  resp: the used figure is not dimmed [I]
  serves: N7
  touches: D144
# The discriminating half of the pair (the feature file's comment): a renderer
# that dimmed always would otherwise pass.

D146 2026-12-01 [I]
  pre: an API session with no rate-limit meter [I]
  trig: When the economy screen renders [I]
  resp: the screen says window economy is for subscription plans, still shows the session cost, and shows no invented burn rate or time to the limit [I]
  sib: none -- the entry is itself the degraded case, ruled
  serves: N7
  touches: none
# "decision: subscription-only" in the feature file's section comment.

D147 2026-12-01 [I]
  pre: a session with its windows, context and cost [I]
  trig: When the status line renders [I]
  resp: one plain-text line names the model, the binding window with its time to the limit, the context share and the cost, with no colour codes [I]
  sib: none -- the feature file states no failure case for it
  serves: N7
  touches: none
# statusline.feature, June 2026: the line Claude Code itself invokes.

D148 2026-12-01 [I]
  pre: the limit is imminent [I]
  trig: When the status line renders [I]
  resp: the line carries a warning marker [I]
  sib: none -- an edge world of D147, ruled as its own wanted answer
  serves: N7
  touches: D147

D149 2026-12-01 [I]
  pre: the binding window is in the critical zone [I]
  trig: When the status line renders [I]
  resp: the line shows that window's used percentage, the same floored whole number the economy screen shows [I]
  sib: D150
  serves: N7
  touches: none

D150 2026-12-01 [I] !
  pre: the binding window is below the critical zone [I]
  trig: When the status line renders [I]
  resp: the line shows the time to the limit and no used percentage [I]
  serves: N7
  touches: D149

D151 2026-12-01 [I]
  pre: an API session with no rate limits [I]
  trig: When the status line renders [I]
  resp: the line says there are no limits and shows no invented time to the limit [I]
  sib: none -- an edge world of D149, ruled as its own wanted answer
  serves: N7
  touches: D149

D152 2026-12-01 [I>V]
  pre: several ccr instances run on the same account and one has captured the account-wide meters more recently [I>V]
  trig: When the meters are reconciled [I>V]
  resp: the lagging instance takes the freshest sibling's five-hour and weekly readings, whatever model each is using [I>V]
  sib: D153
  serves: N7
  touches: none
# account-limits.feature, 2026-07-03. Origin, per features/README.md: the bug
# the owner reported, "the sidecars don't agree".

D153 2026-12-01 [I] !
  pre: a sibling instance is on a different account, even one whose five-hour window happens to reset at the same instant [I]
  trig: When the meters are reconciled [I]
  resp: that sibling is ignored whole and the local readings stand [I]
  serves: N7
  touches: D152

D154 2026-12-01 [I]
  pre: the local reading is higher than the sibling's [I]
  trig: When the meters are reconciled [I]
  resp: the local reading stands; reconciliation never drives a meter backwards [I]
  sib: none -- an edge world of D152, ruled as its own wanted answer
  serves: N7
  touches: D152

D155 2026-12-01 [I]
  pre: a sibling's window has already rolled over [I]
  trig: When the meters are reconciled [I]
  resp: its reading is not treated as fresh [I]
  sib: none -- an edge world of D152, ruled as its own wanted answer
  serves: N7
  touches: D152

N7 2026-12-01 [I] user 5
  need: On a subscription plan, I need to see how long I have until I hit a limit, which window is the wall, and what clearing would buy me, in plain words and at a glance, so that I can decide whether to keep going, clear, or stop. [I]
# The need behind burn-rate, economy, statusline and account-limits (D124 to
# D155). ccr's founding purpose, per package.json: "subscription burn-rate &
# economy for your Claude Code sessions". The sentence is the transcriber's;
# no interview recorded it. Weight guessed.

N8 2026-12-01 [I] user 3
  need: While Claude works, I need to see beside it what the session is doing, which tools and commands it ran and how much it has generated, so that I can follow along without scrolling the conversation. [I]
# The need behind the feed and the transcript reader under it. Transcriber's
# sentence; weight guessed.

N9 2026-12-01 [I] user 2
  need: Before I resume an old session, I need to know what resuming it would cost in context and whether its cache is still warm, so that I can choose between resuming and starting fresh. [I]
# The need behind the resume advisor. Transcriber's sentence; weight guessed.

N10 2026-12-01 [I] user 4
  need: While one long operation runs and nothing new arrives, I need the dashboard to keep showing its last numbers and say how old they are, so that I never read a quiet stretch as a dead session. [I]
# The need behind liveness. The owner's reported annoyance, quoted in the
# feature file and features/README.md: "times out too quickly".

D156 2026-12-01 [I]
  pre: a session has run tools and commands [I]
  trig: When the feed renders [I]
  resp: recent tool calls are listed each with a compact argument, skills and slash commands are shown as commands, a header counts calls per tool, and rolling figures give files touched and output generated [I]
  sib: none -- the feature file states no failure case for it
  serves: N8
  touches: none
# feed.feature, June 2026; origin per features/README.md: design, the live
# tool and skills feed.

D157 2026-12-01 [I]
  pre: more events have happened than the feed has lines for [I]
  trig: When the feed renders [I]
  resp: only the most recent events are shown [I]
  sib: none -- an edge world of D156, ruled as its own wanted answer
  serves: N8
  touches: D156

D158 2026-12-01 [I]
  pre: nothing has happened yet [I]
  trig: When the feed renders [I]
  resp: the feed output is empty [I]
  sib: none -- an edge world of D156, ruled as its own wanted answer
  serves: N8
  touches: D156

D159 2026-12-01 [I]
  pre: a tool name, an argument or a command is longer than the width the feed is given [I]
  trig: When the feed renders [I]
  resp: every line fits that width, and what was cut ends in an ellipsis [I]
  sib: D160
  serves: N8
  touches: none
# The same Windows Terminal report as D134.

D160 2026-12-01 [I] !
  pre: the pane is wide and the argument short [I]
  trig: When the feed renders [I]
  resp: the argument is shown whole and no line ends in an ellipsis [I]
  serves: N8
  touches: D159

D161 2026-12-01 [I]
  pre: a Claude Code session transcript [I]
  trig: When the transcript is parsed [I]
  resp: tool calls come out as events with a compact argument and a count per tool, and slash commands and Skill invocations come out as commands [I]
  sib: D162
  serves: N8
  touches: none
# transcripts.feature, June 2026: the shared reader under the feed and the
# resume list.

D162 2026-12-01 [I] !
  pre: the transcript holds a malformed line [I]
  trig: When the transcript is parsed [I]
  resp: the line is skipped, parsing does not fail, and the records after it are still read [I]
  serves: N8
  touches: D161

D163 2026-12-01 [I]
  trig: When the transcript is parsed [I]
  resp: the session's title and last prompt come from the freshest markers, and its branch and working directory are read [I]
  sib: none -- the feature file states no failure case for it
  serves: N8 N9
  touches: none

D164 2026-12-01 [I]
  trig: When the transcript is parsed [I]
  resp: input and output tokens are totalled across assistant turns [I]
  sib: D165
  serves: N8 N9
  touches: none

D165 2026-12-01 [I] !
  pre: one message is split across several records, each repeating its usage [I]
  trig: When the transcript is parsed [I]
  resp: that message's tokens are counted once [I]
  serves: N8 N9
  touches: D164

D166 2026-12-01 [I]
  pre: a title, a file name or a tool name carries control characters [I]
  trig: When the transcript is parsed [I]
  resp: no displayed field keeps a control character [I]
  sib: none -- the entry is itself the failure case, hostile text, ruled
  serves: N8
  touches: none

D167 2026-12-01 [I]
  pre: the captured snapshot names a transcript path inside Claude Code's projects directory [I]
  trig: When the path is resolved [I]
  resp: it is accepted [I]
  sib: D168
  serves: N8
  touches: none

D168 2026-12-01 [I] !
  pre: the snapshot names a path outside the projects directory, one that climbs out of it, or a file that is not a transcript [I]
  trig: When the path is resolved [I]
  resp: it is rejected [I]
  serves: N8
  touches: D167

D169 2026-12-01 [I]
  pre: a past session with its last turn and the time since it was active [I]
  trig: When the advisor row is built [I]
  resp: the cost is the context the last turn fed back, as a share of the model's window, with the cache marked warm or cold by age [I]
  sib: none -- the feature file states no failure case for it
  serves: N9
  touches: none
# resume.feature, June 2026; origin per features/README.md: design, a
# resume-cost advisor and not a picker.

D170 2026-12-01 [I]
  trig: When the advisor renders [I]
  resp: sessions are listed with their cost columns, selection is left to Claude Code's own resume, and no share of the rate-limit window is claimed [I]
  sib: none -- the feature file states no failure case for it
  serves: N9
  touches: none

D171 2026-12-01 [I]
  pre: a session's context is near the window's end [I]
  trig: When the advisor renders [I]
  resp: the row is flagged as near a clear [I]
  sib: none -- an edge world of D170, ruled as its own wanted answer
  serves: N9
  touches: D170

D172 2026-12-01 [I]
  pre: the current project has no sessions to list [I]
  trig: When the advisor renders [I]
  resp: the output suggests widening to all projects [I]
  sib: none -- an edge world of D170, ruled as its own wanted answer
  serves: N9
  touches: D170

D173 2026-12-01 [I>V]
  pre: the status snapshot has not been updated for minutes and no exit sentinel is present [I>V]
  trig: When the sidecar renders [I>V]
  resp: the dashboard stays with its last-known numbers; the age of the snapshot alone never blanks the screen or claims the session ended [I>V]
  sib: D174
  serves: N10
  touches: none
# liveness.feature, June 2026. The owner's reported bug, quoted in the file:
# "times out too quickly". The file's stated principle: the cadence of status
# updates is not a liveness signal.

D174 2026-12-01 [I] !
  pre: the exit sentinel is present [I]
  trig: When the sidecar renders [I]
  resp: the screen says the session ended and the live meters are gone; the sentinel is the only signal that means ended [I]
  serves: N10
  touches: D173

D175 2026-12-01 [I]
  pre: the snapshot is older than the staleness threshold [I]
  trig: When the sidecar renders [I]
  resp: a dim note saying how long ago it was updated is appended and the dashboard stays [I]
  sib: none -- the feature file states no failure case for it
  serves: N10
  touches: none

D176 2026-12-01 [I]
  pre: the staleness threshold is set higher through its environment variable [I]
  trig: When the sidecar renders [I]
  resp: no note is shown until that threshold is passed [I]
  sib: none -- an edge world of D175, ruled as its own wanted answer
  serves: N10
  touches: D175

D177 2026-12-01 [I]
  trig: When the sidecar decides whether to show the ended screen [I]
  resp: it uses only the exit sentinel and the snapshot's age, and never inspects a process tree [I]
  sib: none -- the entry is itself a refusal, ruled
  serves: N10
  touches: none

N11 2026-12-01 [I] user 4
  need: On a machine where the tmux launcher cannot run, native Windows and the VS Code terminal, I need `ccr` to give me Claude Code and the live sidecar side by side with nothing else to install or configure, so that ccr works wherever I run Claude Code. [I]
# The need behind the Windows fast release and the VS Code path. SPEC.md's
# stated goal: launch a live side-by-side sidecar on native Windows without
# WSL and without breaking the zero-dependency, no-config-mutation contract.
# SPEC.md is historical; the acceptance criteria its @AC tags name are the
# record transcribed here. Transcriber's sentence; weight guessed.

N12 2026-12-01 [I] user 5
  need: I need ccr never to change Claude Code's own configuration or credentials, so that trying ccr, or removing it, leaves my Claude Code exactly as it was. [I]
# ccr's standing contract (SPEC.md's scope line, README): no file under
# Claude Code's configuration directory is mutated; the status line is
# injected per launch. Transcriber's sentence; weight guessed.

D178 2026-12-01 [I]
  pre: native Windows with Node, Claude Code and Windows Terminal on the path [I]
  trig: When `ccr` is run bare [I]
  resp: one Windows Terminal window opens with two panes, Claude Code on the left started with a temporary settings file and the sidecar on the right at about a third of the width or the share its environment variable sets, both given the same state directory, and the process exits zero [I]
  sib: D179
  serves: N11
  touches: none
# windows-launcher.feature, 2026-06-25; SPEC.md acceptance criterion 8.2,
# tagged @AC2 in the file.

D179 2026-12-01 [I] !
  pre: a stale exit sentinel is left in the state directory [I]
  trig: When `ccr` is run [I]
  resp: the sentinel is removed before the panes start and the state directory is ensured to exist [I]
  serves: N11
  touches: D178

D180 2026-12-01 [I]
  pre: ccr is run from some directory, including one whose name holds a percent sign or a backtick [I]
  trig: When `ccr` is run [I]
  resp: both panes start in that directory and it is recorded as the launch directory [I]
  sib: D181
  serves: N11
  touches: none
# @AC10. The backtick and percent cases were measured on Windows with
# scripts/probe-wt.js, per the feature file.

D181 2026-12-01 [I] !
  pre: the directory is one Windows Terminal cannot be given: it holds a semicolon, is longer than the terminal accepts, or is a network path [I]
  trig: When `ccr` is run [I]
  resp: the launch still proceeds with no starting directory, the error stream names the actual reason and offers the one remedy that exists for a network path, and no launch directory is recorded [I]
  serves: N11
  touches: D180

D182 2026-12-01 [I]
  pre: the profile switcher is on the path and the named profile exists [I]
  trig: When `ccr` is run with a profile name [I]
  resp: Claude Code is started through the switcher for that profile, and the launch takes a slot like a bare one [I]
  sib: D183
  serves: N11
  touches: none
# @AC6, SPEC.md criterion 8.6.

D183 2026-12-01 [I] !
  pre: the profile does not exist, the switcher is missing, or the name holds characters outside letters, digits, dot, underscore and hyphen [I]
  trig: When `ccr` is run with that profile name [I]
  resp: the error stream says what is wrong, listing the available profiles or the allowed characters, the process exits non-zero, and nothing is spawned [I]
  serves: N11
  touches: D182

D184 2026-12-01 [I]
  pre: the node path, the ccr script, the state directory, the settings file and the sidebar share are known [I]
  trig: When the Windows Terminal arguments are built [I]
  resp: the first pane is a new tab running Claude Code, a vertical split follows at the sidebar share, the pane separator is its own token, each pane's command sets the state directory for itself, the launch targets the current window, the sidecar sweeps closed at session end, and the first pane writes the exit sentinel after Claude exits [I]
  sib: none -- the feature file states no failure case for it
  serves: N11
  touches: none
# wt-args-builder.feature, 2026-06-25; @AC9, the pure launch logic that
# SPEC.md criterion 8.9 says gets unit coverage.

D185 2026-12-01 [I]
  pre: Windows Terminal is not on the path [I]
  trig: When it is looked for [I]
  resp: the answer is none, with no error raised [I]
  sib: none -- an edge world of D184, ruled as its own wanted answer
  serves: N11
  touches: D184

D186 2026-12-01 [I]
  trig: When the Windows Terminal arguments are built [I]
  resp: the settings file is passed by its path and no inline settings appear on the command line [I]
  sib: none -- the feature file states no failure case for it
  serves: N11 N12
  touches: none

D187 2026-12-01 [I]
  trig: When `ccr` is run [I]
  resp: a temporary settings file carrying a command-type status line is written and passed to Claude Code, its command naming node and the ccr script by path [I]
  sib: D188
  serves: N12
  touches: none
# statusline-injection.feature, 2026-06-25; @AC8, SPEC.md criterion 8.8.

D188 2026-12-01 [I] !
  pre: a snapshot of Claude Code's configuration directory is taken before launch [I]
  trig: When `ccr` is run and the window later closes [I]
  resp: no file under that directory has changed; credentials and profile links are untouched [I]
  serves: N12
  touches: D187

D189 2026-12-01 [I]
  trig: When the window closes [I]
  resp: the temporary settings file is removed, best effort [I]
  sib: none -- an edge world of D187, ruled as its own wanted answer
  serves: N12
  touches: D187

D190 2026-12-01 [I]
  pre: native Windows with Node, ccr and Windows Terminal present [I]
  trig: When `ccr doctor` is run [I]
  resp: it reports node, ccr on the path and Windows Terminal as the sidecar host, reports the profile switcher as optional, and says nothing about needing the Linux subsystem [I]
  sib: D191
  serves: N11
  touches: none
# doctor-windows.feature, 2026-06-25; @AC1, SPEC.md criterion 8.1.

D191 2026-12-01 [I] !
  pre: Windows Terminal is not found [I]
  trig: When `ccr doctor` is run [I]
  resp: it warns, suggests the install command, and notes the command line still works [I]
  serves: N11
  touches: D190

D192 2026-12-01 [I]
  pre: native Windows without Windows Terminal [I]
  trig: When `ccr` is run bare [I]
  resp: it prints guidance to the commands that still work and to installing Windows Terminal, exits non-zero, and raises no unhandled error [I]
  sib: none -- the entry is itself the degraded case, ruled
  serves: N11
  touches: none
# fallback-no-wt.feature, 2026-06-25; @AC7, SPEC.md criterion 8.7.

N13 2026-12-01 [I] user 5
  need: The sidebar draws text that other programs and other people wrote, so I need it to hold no capability beyond drawing, never reading my keystrokes, running a command, signalling a process or blocking on a planted file, so that nothing it displays can act on my session or freeze my screen. [I]
# The need behind every @security scenario of the sidecar. Its statement in
# the record: sidecar-hosting.feature, "The sidecar renders untrusted blob
# content, so it must hold no input channel — that is a structural
# invariant, not a preference"; docs/PANE-CONTRACT.md's threat model.
# Transcriber's sentence; weight guessed.

N14 2026-12-01 [I] user 3
  need: I need one key to move the sidebar between its views on every host ccr runs in, so that the view I want is always one press away. [I]
# The need behind view cycling: the tmux binding, and the key reader for
# hosts that bind no key. Transcriber's sentence; weight guessed.

D193 2026-12-01 [I]
  pre: the split window has opened and Claude writes status snapshots as it works [I]
  trig: When the sidecar pane renders [I]
  resp: it waits in words until the first snapshot, then draws the economy panel from the snapshot's own numbers and keeps the tool feed moving as the transcript grows [I]
  sib: none -- the feature file states no failure case for it
  serves: N7 N8 N11
  touches: none
# sidecar-hosting.feature, 2026-06-25; @AC3 and @AC4, SPEC.md criteria 8.3
# and 8.4.

D194 2026-12-01 [I]
  pre: Claude wrote a snapshot and then went quiet for minutes [I]
  trig: When the sidecar redraws [I]
  resp: the panel is still shown, with a dim note of how long ago it was updated [I]
  sib: none -- an edge world of D193, ruled as its own wanted answer
  serves: N10
  touches: D193

D195 2026-12-01 [I]
  pre: the sidecar is drawing the live panel [I]
  trig: When Claude exits and its pane drops the exit sentinel [I]
  resp: the sidecar shows the session-ended state with no manual step [I]
  sib: none -- the feature file states no failure case for it
  serves: N10 N11
  touches: none
# @AC5, SPEC.md criterion 8.5.

D196 2026-12-01 [I]
  pre: the tmux launcher splits the sidebar pane [I]
  trig: When a stray scroll puts that pane into copy mode [I]
  resp: a hook scoped to that pane alone cancels the mode at once, and the Claude pane keeps its scrollback [I]
  sib: none -- the entry is itself the failure case, a frozen sidebar, ruled
  serves: N10
  touches: none

D197 2026-12-01 [I]
  pre: the tmux launcher binds the view-cycle key [I]
  trig: When the key is pressed [I]
  resp: the host runs ccr's own cycle command against this instance's state directory, each press recorded as one request the sidecar reads, and the sidecar reads no keystroke of its own [I]
  sib: D198
  serves: N13 N14
  touches: none

D198 2026-12-01 [I] !
  pre: anything running as the user can write the state directory, and may plant a pipe where the request is read [I]
  trig: When the view-cycle command runs or the sidecar checks for requests [I]
  resp: no signal is sent to any process, the only thing that can change is which view is shown, and the check never blocks [I]
  serves: N13
  touches: D197
# The first build signalled the sidecar by a pid read from a writable file,
# which made the hotkey a kill primitive (reproduced, per the feature file).

D199 2026-12-01 [I]
  pre: the tmux server outlives the launcher that bound the key [I]
  trig: When the key is pressed after the launcher has exited [I]
  resp: the helper it runs is still there, kept inside the instance's state directory [I]
  sib: none -- an edge world of D197, ruled as its own wanted answer
  serves: N14
  touches: D197

D200 2026-12-01 [I]
  pre: no sidecar is running [I]
  trig: When the view-cycle command runs [I]
  resp: it exits cleanly and does nothing else [I]
  sib: none -- an edge world of D197, ruled as its own wanted answer
  serves: N14
  touches: D197

D201 2026-12-01 [I]
  pre: the machine has no node version manager and no node on the path [I]
  trig: When the tmux launcher runs [I]
  resp: it reports that node was not found, and does not abort in silence before that check [I]
  sib: none -- the entry is itself the failure case, a silent abort, ruled
  serves: N11
  touches: none

D202 2026-12-01 [I]
  pre: a pipe or link is planted where the sidecar writes its heartbeat [I]
  trig: When the sidecar beats [I]
  resp: the beat completes without blocking and the heartbeat is a regular file again [I]
  sib: none -- the entry is itself the failure case, a planted file, ruled
  serves: N13
  touches: none

D203 2026-12-01 [I]
  pre: several instances are running under tmux [I]
  trig: When the launcher talks to tmux [I]
  resp: each instance has its own tmux server, named from its session, so one server's death or key bindings never reach another instance [I]
  sib: none -- the entry is itself the fix for the shared failure
  serves: N15
  touches: none
# The incident of 2026-08-02, per the feature file: an agent inside one
# instance killed the shared server and took every instance with it.

D204 2026-12-01 [I]
  pre: ccr is run inside a VS Code integrated terminal [I]
  trig: When `ccr` is run bare [I]
  resp: Claude starts in the current pane with a temporary settings file, a prominent banner shows the split key for the platform and the sidecar command, that command names the state directory and is copied to the clipboard, and the process exits with Claude's exit code; the hint command reprints the steps without starting Claude [I]
  sib: none -- the feature file states no failure case for it
  serves: N11
  touches: none
# vscode-sidecar.feature, 2026-06-25; SPEC.md section ten, criteria 10.1 to
# 10.6, all tagged @AC10 in the file.

D205 2026-12-01 [I]
  pre: this host binds no key of its own [I]
  trig: When `ccr` is run [I]
  resp: the sidecar command brings its own key reader and the banner names the keys that cycle the views [I]
  sib: none -- an edge world of D204, ruled as its own wanted answer
  serves: N11 N14
  touches: D204

D206 2026-12-01 [I]
  trig: When Claude exits [I]
  resp: the exit sentinel is dropped in the state directory and the temporary settings file is removed [I]
  sib: none -- an edge world of D204, ruled as its own wanted answer
  serves: N11
  touches: D204

D207 2026-12-01 [I]
  pre: a live sidecar is already attached to the state directory [I]
  trig: When `ccr` is run again [I]
  resp: a short note says the attached sidecar picks the session up, with no banner and nothing copied [I]
  sib: D208
  serves: N11
  touches: none

D208 2026-12-01 [I] !
  pre: the sidecar's heartbeat has stopped beating [I]
  trig: When `ccr` is run [I]
  resp: the split banner is shown as on a first launch; a stale heartbeat never suppresses it [I]
  serves: N11
  touches: D207

D209 2026-12-01 [I]
  pre: a sidecar is running and a newer one claims the same state directory [I]
  trig: When the older one notices [I]
  resp: it paints a hand-off note and exits, leaving the newer one's heartbeat in place [I]
  sib: none -- an edge world of D207, ruled as its own wanted answer
  serves: N11
  touches: D207

D210 2026-12-01 [I]
  pre: the profile switcher is on the path and the named profile exists [I]
  trig: When `ccr` is run with a profile name [I]
  resp: Claude starts through the switcher for that profile and inherits the instance's state directory, so two accounts running at once never write into each other's state [I]
  sib: D211
  serves: N11 N15
  touches: none

D211 2026-12-01 [I] !
  pre: the named profile does not exist [I]
  trig: When `ccr` is run with that name [I]
  resp: the error stream says the profile was not found and no Claude process is started [I]
  serves: N11
  touches: D210

D212 2026-12-01 [I]
  pre: the sidecar is started with a key reader [I]
  trig: When the cycle key is pressed, once or in a burst, in any encoding a terminal sends it [I]
  resp: the sidebar is asked to advance one view per press, none collapsed [I]
  sib: D213
  serves: N14
  touches: none
# sidecar-hotkeys.feature. Its own header: a DRAFT of 2026-08-05, written
# from a build ruling rather than a scope interview, awaiting the owner's
# review of the text.

D213 2026-12-01 [I] !
  trig: When a key the sidebar does not own is pressed [I]
  resp: the sidebar is not asked to advance [I]
  serves: N14
  touches: D212

D214 2026-12-01 [I]
  pre: the sidecar is started with a key reader [I]
  trig: When the panel starts [I]
  resp: its input is closed; the key reader is a separate process and the panel never receives the terminal's input [I]
  sib: none -- the entry is itself a refusal, ruled
  serves: N13
  touches: none

D215 2026-12-01 [I]
  pre: the key reader has put the terminal in raw mode [I]
  trig: When the panel stops, by an interrupt, by itself, or by failing to start [I]
  resp: the terminal is taken out of raw mode on every one of those exits [I]
  sib: none -- the feature file states no failure case for it
  serves: N14
  touches: none

D216 2026-12-01 [I]
  pre: standard input is not a terminal [I]
  trig: When the sidecar is started with a key reader [I]
  resp: the panel still runs and raw mode is never asked for [I]
  sib: none -- an edge world of D215, ruled as its own wanted answer
  serves: N14
  touches: D215

D217 2026-12-01 [I]
  pre: the sidecar is asked to open on a given view [I]
  trig: When it draws its first frame [I]
  resp: that view is the one drawn [I]
  sib: D218
  serves: N14
  touches: none

D218 2026-12-01 [I] !
  pre: the view asked for is not a view index [I]
  trig: When ccr is run [I]
  resp: it exits with a usage error naming the view flag, and no panel is started [I]
  serves: N14
  touches: D217

N15 2026-12-01 [I] user 5
  need: I need to run several ccr instances at once, each in its own terminal, with a second launch never disturbing the first and each one easy to tell apart and to address, so that I can work in many repositories and accounts side by side. [I]
# The need behind the instance slots and the instance layout. The fence's
# vision line, confirmed by the owner on 2026-08-06: "a second `ccr` must
# never destroy the first's session". Its origin: a macOS beta tester who
# could not have two ccr instances up at once (instance-slots.feature).
# Transcriber's sentence; weight guessed.

D219 2026-12-01 [I]
  pre: zero or more ccr instances are already running [I]
  trig: When a bare ccr picks its namespace [I]
  resp: it takes the lowest free slot, with that slot's own state directory and its own session name, the first slot keeping the historical session name [I]
  sib: D220
  serves: N15
  touches: none
# instance-slots.feature. Reported by a macOS beta tester, per the file's
# header: a second bare launch killed the first's session and shared its
# state.

D220 2026-12-01 [I] !
  pre: two launchers start together against the same free slot, or against the slot of a session that has ended [I]
  trig: When both pick a namespace [I]
  resp: they take different slots; a slot is reserved exclusively whether it is free or being reused [I]
  serves: N15
  touches: D219

D221 2026-12-01 [I]
  pre: a session is live, even with its sidebar closed, or detached with only its sidebar beating, or still starting with no sidebar yet [I]
  trig: When a bare ccr picks its namespace [I]
  resp: that slot counts as held and the new launch steps past it [I]
  sib: D222
  serves: N15
  touches: none

D222 2026-12-01 [I] !
  pre: a slot's session has ended, whether its sidebar is still attached or the whole instance is gone [I]
  trig: When a bare ccr picks its namespace [I]
  resp: the slot is free again and is reused; an attached sidebar's heartbeat is left untouched and the caller is told one is attached [I]
  serves: N15
  touches: D221

D223 2026-12-01 [I]
  pre: a slot's directory has been replaced with a link [I]
  trig: When a bare ccr picks its namespace [I]
  resp: that slot is skipped and the link's target is untouched [I]
  sib: none -- the entry is itself the failure case, a planted link, ruled
  serves: N13 N15
  touches: none

D224 2026-12-01 [I>V]
  pre: a session holds a slot [I>V]
  trig: When ccr picks its namespace for a named profile [I>V]
  resp: the profile launch takes a slot like any other [I>V]
  sib: none -- the feature file states no failure case for it
  serves: N15
  touches: none
# Ruled 2026-08-06, the profiles-removal ruling, per the feature file: the
# per-profile namespace had let two launches of one profile kill each other.

D225 2026-12-01 [I]
  pre: the user has set the state directory or the session name through the environment [I]
  trig: When a bare ccr picks its namespace [I]
  resp: no slot is assigned; an explicit choice outranks an automatic one [I]
  sib: none -- an edge world of D224, ruled as its own wanted answer
  serves: N15
  touches: D224

D226 2026-12-01 [I>V]
  pre: every slot is held by a live session [I>V]
  trig: When a bare ccr picks its namespace [I>V]
  resp: the launch is refused [I>V]
  sib: none -- the entry is itself the failure case, no slot left, ruled
  serves: N15
  touches: none
# Ruled 2026-08-06, per the feature file: refusal replaces the old fallback
# to the shared container, which was the reported bug.

D227 2026-12-01 [I]
  pre: the tmux launcher resolves a bare launch [I]
  trig: When it reads its namespace [I]
  resp: the session name and the state directory come from two environment variables and the socket name follows the session name; the launcher needs no knowledge of slots [I]
  sib: none -- the feature file states no failure case for it
  serves: N15
  touches: none

D228 2026-12-01 [I]
  pre: two slots are on the same account and one has captured the account-wide meters more recently [I]
  trig: When the first slot's meters are reconciled from disk [I]
  resp: it takes the fresher reading [I]
  sib: none -- the feature file states no failure case for it
  serves: N7 N15
  touches: none

D229 2026-12-01 [I>V]
  pre: a bare launch from a directory [I>V]
  trig: When ccr launches [I>V]
  resp: the instance's name is the repository directory's name, or the working directory's name outside a repository [I>V]
  sib: D230
  serves: N15
  touches: none
# instance-naming.feature, scoped 2026-08-06 in the instance layout
# interview; the fence was confirmed by the owner that day.

D230 2026-12-01 [I>V] !
  pre: the directory's name holds characters outside letters, digits, dot, underscore and hyphen [I>V]
  trig: When ccr launches [I>V]
  resp: each such character becomes a dash, and a name with nothing legal left falls back to the slot number [I>V]
  serves: N13 N15
  touches: D229
# The mapping is load-bearing for security, per the feature file: the name
# reaches the terminal title inside an escape sequence.

D231 2026-12-01 [I>V]
  pre: a live instance already has the name the new launch would derive [I>V]
  trig: When ccr launches [I>V]
  resp: the new name takes the lowest numeric suffix free among all live names, never the slot number, and suffixes run on past nine [I>V]
  sib: D232
  serves: N15
  touches: none

D232 2026-12-01 [I>V] !
  pre: the instance that held a name has exited [I>V]
  trig: When ccr launches from a directory of that name [I>V]
  resp: the name is free again and is taken without a suffix [I>V]
  serves: N15
  touches: D231

D233 2026-12-01 [I>V]
  pre: the user passes a name with the name flag [I>V]
  trig: When ccr launches [I>V]
  resp: the name is taken as given, and a bare positional beside it still names a profile [I>V]
  sib: D234
  serves: N15
  touches: none

D234 2026-12-01 [V] !
  pre: the explicit name holds an illegal character, or is already the name of a live instance [V]
  trig: When ccr launches [V]
  resp: the launch fails with a message naming the allowed characters or the live instance; an explicit name is rejected, never mapped or suffixed [V]
  serves: N15
  touches: D233
# Ruled 2026-08-06, the owner's words in the feature file: "refuse makes the
# most sense".

D235 2026-12-01 [I>V]
  pre: an instance launched with or without a profile and with or without an explicit name [I>V]
  trig: When the terminal title is composed [I>V]
  resp: the title is the instance's name, prefixed by the profile and a slash when there is one, also when the namespace was set through the environment [I>V]
  sib: D236
  serves: N15
  touches: none
# instance-identity.feature, scoped 2026-08-06. Three surfaces, three jobs,
# ruled together: the title is the tab's address.

D236 2026-12-01 [I>V] !
  pre: the session has changed directory into another repository [I>V]
  trig: When the title is observed afterwards [I>V]
  resp: it is unchanged; the title is never retitled mid-session [I>V]
  serves: N15
  touches: D235

D237 2026-12-01 [V]
  pre: an instance with a name, working in a repository [V]
  trig: When the status line renders [V]
  resp: the line begins with the name, an at sign and the repository the session is in now, following a move mid-session; outside a repository the location is the directory [V]
  sib: D238
  serves: N15
  touches: none
# The owner's words, in the feature file: "at the bottom makes the most
# sense, because that's where someone is typing and knowing which session
# they are in reduces errors." The at sign: "so it's clear instance vs
# directory."

D238 2026-12-01 [I>V] !
  pre: the location is the same as the name [I>V]
  trig: When the status line renders [I>V]
  resp: the name is shown once and the pair is not repeated [I>V]
  serves: N15
  touches: D237
# Ruled 2026-08-06, per the feature file.

D239 2026-12-01 [I>V]
  pre: the binding window is close to its limit [I>V]
  trig: When the status line renders [I>V]
  resp: the imminent-limit marker comes before the identity [I>V]
  sib: none -- an edge world of D237, ruled as its own wanted answer
  serves: N15
  touches: D237

D240 2026-12-01 [I>V]
  pre: the name is too long for the line [I>V]
  trig: When the status line renders [I>V]
  resp: the name is shortened with an ellipsis the same way every render, and the repository stays whole [I>V]
  sib: none -- an edge world of D237, ruled as its own wanted answer
  serves: N15
  touches: D237
# Marquee scrolling and alternate flashing were rejected (the fence, roads
# not taken).

D241 2026-12-01 [I>V]
  pre: an instance with a name [I>V]
  trig: When its sidebar draws [I>V]
  resp: the sidebar shows that name [I>V]
  sib: none -- the feature file states no failure case for it
  serves: N15
  touches: none

D242 2026-12-01 [I>V]
  pre: zero or more instances are live, including one of the same profile [I>V]
  trig: When ccr launches, bare or with a profile [I>V]
  resp: the new instance's state lives in its own owner-only slot directory under the instances container, a profile launch is an instance like any other, and the instances already live stay live [I>V]
  sib: D243
  serves: N15
  touches: none
# instance-lifecycle.feature, scoped 2026-08-06. Ruled that day: there is no
# profiles tree; instances are ephemeral.

D243 2026-12-01 [V] !
  pre: the largest allowed number of instances is already live [V]
  trig: When a bare ccr launches [V]
  resp: the launch fails saying every slot is in use [V]
  serves: N15
  touches: D242
# Ruled 2026-08-06: refusal replaces the fall-back to the shared home. The
# cap is the account meter merge's sibling limit (the fence, roads not
# taken: a larger cap).

D244 2026-12-01 [I>V]
  pre: one slot below the cap is still free [I>V]
  trig: When a bare ccr launches [I>V]
  resp: it takes that last slot [I>V]
  sib: none -- an edge world of D242, ruled as its own wanted answer
  serves: N15
  touches: D242

D245 2026-12-01 [I>V]
  pre: an instance's session has ended, politely or by being killed [I>V]
  trig: When the session ends, or at the next launch for a killed one [I>V]
  resp: the instance's directory is deleted and the account's burn history is still present [I>V]
  sib: D246
  serves: N15
  touches: none
# The fence: instances are "literally deleted after exiting".

D246 2026-12-01 [I>V] !
  pre: a live instance's heartbeat has been silent for a long time while its recorded process still exists [I>V]
  trig: When a bare ccr launches [I>V]
  resp: that instance's directory is untouched; deletion needs a dead process, never a quiet heartbeat [I>V]
  serves: N15
  touches: D245

D247 2026-12-01 [I>V]
  pre: two instances run on the same account [I>V]
  trig: When one redraws its sidebar [I>V]
  resp: it shows its own context and cost and the account-wide meter the other has moved; panels are per instance, the account meters shared [I>V]
  sib: none -- the feature file states no failure case for it
  serves: N7 N15
  touches: none

D248 2026-12-01 [I>V]
  pre: a user settings file with known contents [I>V]
  trig: When a bare ccr launches [I>V]
  resp: the file is unchanged and the session is still handed the ccr status line [I>V]
  sib: none -- the entry is itself a refusal, ruled
  serves: N12 N15
  touches: none

D249 2026-12-01 [I>V]
  pre: a live instance has captured a status [I>V]
  trig: When `ccr doctor` runs [I>V]
  resp: it reports that captured status from the instance's own slot directory [I>V]
  sib: none -- the feature file states no failure case for it
  serves: N15
  touches: none

D250 2026-12-01 [V]
  pre: the ccr home is in the old layout, holding profile directories, loose droppings and burn history, or a migration was interrupted before its marker was written [V]
  trig: When a bare ccr launches [V]
  resp: burn history moves to the container's top level, the old profile directories and droppings are swept, every directory made is owner-only, and the layout marker is written last [V]
  sib: D251
  serves: N15
  touches: none
# instance-migration.feature, scoped 2026-08-06 and redrafted that day under
# the profiles-removal ruling, the owner's words: "remove the unnecessary
# directories". The fence excludes migration's removal at 1.0.0 as a future
# release's work.

D251 2026-12-01 [I>V] !
  pre: a live instance of the old layout is running, or the home holds an entry the migration does not recognise [I>V]
  trig: When a bare ccr launches [I>V]
  resp: nothing is moved and the launch fails naming what must be closed or what was unexpected [I>V]
  serves: N15
  touches: D250

D252 2026-12-01 [I>V]
  pre: the home is already migrated, or the new status line has already written a session file at the top level [I>V]
  trig: When a bare ccr launches [I>V]
  resp: nothing is migrated again and what is already in place stays [I>V]
  sib: none -- an edge world of D250, ruled as its own wanted answer
  serves: N15
  touches: D250

D253 2026-12-01 [I>V]
  pre: the home is in the old layout [I>V]
  trig: When `ccr statusline` runs [I>V]
  resp: nothing is moved; migration runs at launch only [I>V]
  sib: none -- an edge world of D250, ruled as its own wanted answer
  serves: N15
  touches: D250

D254 2026-12-01 [I>V]
  pre: an older ccr wrote loose droppings into a migrated home and that session has ended [I>V]
  trig: When a bare ccr launches [I>V]
  resp: the droppings are swept and that session's burn history stays [I>V]
  sib: none -- an edge world of D250, ruled as its own wanted answer
  serves: N15
  touches: D250

D255 2026-12-01 [I>V]
  pre: an instance has logged burn history [I>V]
  trig: When the instance exits and its directory is deleted [I>V]
  resp: the burn history is still in the container, and with no instance live `ccr economy` still prints the account's meters and history, with no per-instance panel [I>V]
  sib: none -- the feature file states no failure case for it
  serves: N7 N15
  touches: none
# instance-persistence.feature, scoped 2026-08-06. The split ruled: account
# state outlives everything, instance state dies with the session.

D256 2026-12-01 [V]
  pre: an instance launched under a name, a profile and a directory [V]
  trig: When its first status arrives carrying the session id [V]
  resp: the account's session log maps that session to the name, the profile and the launch directory at once, and a polite exit marks the entry ended [V]
  sib: D257
  serves: N15
  touches: none
# Two-phase on the owner's words, in the feature file: "even partial
# information allows forensic reconstruction of what happened."

D257 2026-12-01 [I>V] !
  pre: an instance died with its entry still open [I>V]
  trig: When a launch sweeps it [I>V]
  resp: the entry is marked swept, its ended time is the last heartbeat, and then the directory is deleted [I>V]
  serves: N15
  touches: D256

D258 2026-12-01 [I>V]
  pre: history from a session that ended some days ago [I>V]
  trig: When a bare ccr launches [I>V]
  resp: the history is kept through the thirtieth day after the session ended and is gone on the day after [I>V]
  sib: none -- the outline's two rows are the kept case and the gone case
  serves: N15
  touches: none
# The fence, roads not taken: a longer retention would outlive Claude Code's
# own transcripts.

D259 2026-12-01 [I>V]
  pre: one or more instances are live [I>V]
  trig: When an instance-targeted command resolves its instance [I>V]
  resp: an explicit state directory wins, else the live instance whose launch directory contains the current directory, the longest match first, else the single live instance [I>V]
  sib: D260
  serves: N15
  touches: none
# instance-resolution.feature, scoped 2026-08-06: the resolution chain.

D260 2026-12-01 [V] !
  pre: several instances are live and nothing singles one out, including two launched from the same directory [V]
  trig: When the command resolves its instance [V]
  resp: it fails, lists the candidates and offers the instance flag as the way to choose [V]
  serves: N15
  touches: D259
# The owner's words, in the feature file: "you list and offer the prompt,
# because you have no idea what the user is looking for."

D261 2026-12-01 [I>V]
  pre: several instances are live [I>V]
  trig: When an instance-targeted command runs, with or without the instance flag [I>V]
  resp: it acts on the instance named or resolved and heads its output with that instance's name [I>V]
  sib: D262
  serves: N15
  touches: none

D262 2026-12-01 [I>V] !
  pre: the name given matches no live instance, or the command is one that does not target an instance [I>V]
  trig: When ccr runs with the instance flag [I>V]
  resp: the command fails, naming the name as not live or the commands the flag applies to [I>V]
  serves: N15
  touches: D261

D263 2026-12-01 [I>V]
  pre: the state directory variable names the ccr home itself [I>V]
  trig: When a command resolves its instance [I>V]
  resp: the command fails, saying the home is a container and not an instance [I>V]
  sib: none -- the entry is itself a refusal, ruled
  serves: N13 N15
  touches: none

N16 2026-12-01 [I] user 3
  need: I need other tools to be able to show their own status in ccr's sidebar as extra views I deliberately wire up, so that one glance covers the tools I run beside Claude Code without ccr knowing anything about them. [I]
# The need behind external panes. docs/PANE-CONTRACT.md: a pane is a blob
# file a producer writes and the user's configuration names; "Discovery is
# user configuration, not convention." Transcriber's sentence; weight
# guessed.

D264 2026-12-01 [I]
  pre: the user's configuration names a blob path [I]
  trig: When the sidecar starts and the pane renders [I]
  resp: one external pane joins the view cycle for that path, and the sidecar's whole acquisition is safely reading that one file: no other path, no process spawned, no database opened [I]
  sib: none -- the entry is itself a refusal, ruled
  serves: N13 N16
  touches: none
# pane-blobs.feature, 2026-08-01; the contract is docs/PANE-CONTRACT.md,
# version one, and its ruling log.

D265 2026-12-01 [I]
  pre: a valid blob at the configured path [I]
  trig: When the pane renders [I]
  resp: it shows the title and tool, every row in the blob's order with its status light, the basis text unparsed, how long ago the file was written on a ladder of units, and a sparkline from a row's own values [I]
  sib: D266
  serves: N16
  touches: none

D266 2026-12-01 [I] !
  pre: the blob's row list is empty, a spark value is not finite, or the blob carries fields the contract does not know [I]
  trig: When the pane renders [I]
  resp: the body says there are no rows, the row loses only its sparkline, and unknown fields change nothing [I]
  serves: N16
  touches: D265

D267 2026-12-01 [I]
  pre: one row is dark and another is off [I]
  trig: When the pane renders [I]
  resp: the two render differently from each other and from the healthy light, and dark is never quiet [I]
  sib: D268
  serves: N16
  touches: none

D268 2026-12-01 [I] !
  pre: a row carries a status outside the closed set [I]
  trig: When the pane renders [I]
  resp: the row renders as dark, never healthy and never dropped [I]
  serves: N16
  touches: D267

D269 2026-12-01 [I]
  pre: the blob's strings embed escape and control bytes, or a field runs to hundreds of lines [I]
  trig: When the pane renders [I]
  resp: every field shows as inert text with control bytes stripped, the terminal receives no escape sequence from the blob, and an overlong field is clamped to its one-line cell without costing the pane its chrome [I]
  sib: none -- the entry is itself the failure case, hostile content, ruled
  serves: N13 N16
  touches: none

D270 2026-12-01 [I]
  pre: the blob fails validation: a required field is missing, it says broken with no message, it carries a prototype key, or it is malformed some other way [I]
  trig: When the pane renders and the sidecar goes on ticking [I]
  resp: the pane shows a named invalid state with the path and no byte of the file, no shared object is altered, and every tick still completes with the economy view in the cycle [I]
  sib: none -- the entry is itself the failure case, an invalid blob, ruled
  serves: N13 N16
  touches: none

D271 2026-12-01 [I]
  pre: the blob says its producer is broken and gives a message [I]
  trig: When the pane renders [I]
  resp: the pane shows a failure state carrying that message with the basis, and no rows, neither the blob's own nor an earlier healthy blob's [I]
  sib: none -- the entry is itself the failure case, a broken producer, ruled
  serves: N16
  touches: none

D272 2026-12-01 [I]
  pre: the configured path has no file yet, holds text that does not parse, cannot be read as a regular file, is a pipe or a link, is over the size cap, or carries a version ccr does not support [I]
  trig: When the pane renders [I]
  resp: each case is its own named state naming the path, the pane stays in the cycle, no file content is shown, a link is never followed and a pipe never blocks the loop [I]
  sib: none -- the entry is itself the failure cases, each one ruled
  serves: N13 N16
  touches: none

D273 2026-12-01 [I]
  pre: the pane showed a waiting or an error state on the last tick and a valid blob is now at the path [I]
  trig: When the next tick renders [I]
  resp: the pane shows the healthy view with no trace of the earlier state and no user input [I]
  sib: none -- the feature file states no failure case for it
  serves: N16
  touches: none

D274 2026-12-01 [I]
  pre: the tmux host binds ccr's clear key [I]
  trig: When the key is pressed [I]
  resp: a confirmation is asked first, and on confirming the text typed into the Claude pane is the constant from ccr's own source followed by one submit; configuration names which key and supplies no text [I]
  sib: D275
  serves: N13 N14
  touches: none
# docs/PANE-CONTRACT.md, "Hotkeys are a host capability, never a pane
# capability", and its ruling log, which withdrew configurable injected text.

D275 2026-12-01 [I] !
  pre: the panes have been rearranged, the captured Claude pane is gone, no pane id was captured at launch, or a blob carries a field naming a key and a command [I]
  trig: When a host key is pressed [I]
  resp: keystrokes go only to the pane captured at launch, a vanished pane means nothing is typed, a host with no captured pane binds no key at all, and nothing from a blob is ever typed, labelled or bound [I]
  serves: N13
  touches: D274

D276 2026-12-01 [I]
  pre: several blob paths are configured and the sidecar has its own views [I]
  trig: When the user cycles the view [I]
  resp: each external pane appears as a whole view in configuration order with its position shown, none squeezed beside another [I]
  sib: D277
  serves: N16
  touches: none

D277 2026-12-01 [I] !
  pre: a blob has more rows than the pane has lines [I]
  trig: When the pane renders [I]
  resp: a final line says how many more rows exist and carries the worst status among the hidden ones [I]
  serves: N16
  touches: D276

D278 2026-12-01 [I]
  pre: no override is set [I]
  trig: When ccr resolves its configuration path [I]
  resp: it reads its file under the user's own configuration directory, outside the state directory ccr rewrites [I]
  sib: D279
  serves: N13 N16
  touches: none
# pane-config.feature, 2026-08-02. Its header: the contract's sentence
# "Discovery is user configuration, not convention" left the surface unruled;
# this feature is the ruling, expressed as behaviour.

D279 2026-12-01 [I] !
  pre: a configuration file sits in the working directory [I]
  trig: When the sidecar loads its pane configuration [I]
  resp: no pane from that file is configured and ccr never searches upward for one; a repository can never introduce a pane [I]
  serves: N13 N16
  touches: D278

D280 2026-12-01 [I]
  pre: the configuration names blob paths [I]
  trig: When the sidecar loads its pane configuration [I]
  resp: panes are configured in the order written, the same path twice is two panes, a relative path resolves against the configuration file's own directory, and a leading tilde means the user's home whichever separator follows [I]
  sib: D281
  serves: N16
  touches: none

D281 2026-12-01 [I] !
  pre: the pane list mixes valid entries with junk, or an entry carries a prototype key [I]
  trig: When the sidecar loads its pane configuration [I]
  resp: only entries that are objects with a string path become panes, and no shared object is altered [I]
  serves: N13 N16
  touches: D280

D282 2026-12-01 [I]
  pre: the configuration file does not parse, has no pane list, or was saved in a two-byte encoding [I]
  trig: When the sidecar loads its configuration and renders [I]
  resp: no panes are configured, nothing is raised, the error is named for what it is, and the panel says the configuration is the problem while still showing the economy view [I]
  sib: none -- the entry is itself the failure case, a bad configuration, ruled
  serves: N16
  touches: none

D283 2026-12-01 [I]
  pre: the file was saved with a byte-order mark [I]
  trig: When the sidecar loads its pane configuration [I]
  resp: the pane is read as normal and no error is reported [I]
  sib: none -- an edge world of D282, ruled as its own wanted answer
  serves: N16
  touches: D282

D284 2026-12-01 [I]
  pre: no configuration file exists [I]
  trig: When the sidecar loads its pane configuration [I]
  resp: there are no panes, no error is reported, and the economy view still renders [I]
  sib: none -- an edge world of D282, ruled as its own wanted answer
  serves: N16
  touches: D282

D285 2026-12-01 [I]
  pre: the configuration path is a pipe that never yields bytes [I]
  trig: When the sidecar loads its pane configuration [I]
  resp: loading completes without blocking and no panes are configured [I]
  sib: none -- the entry is itself the failure case, a planted pipe, ruled
  serves: N13
  touches: none

N17 2026-12-01 [I>V] user 5
  need: When my sessions fan out subagents, I want to see which exist, what each is doing, and what it is costing me; orchestration must not be a black box. [I>V]
# The root need of the subagent observability views, ratified 2026-08-23
# (features/USER-NEEDS-subagent-views-2026-08-23.md, its N1, weight five).
# That ledger's own N2, N3, N4, N7, N11 and N15 hang under it: alive or done
# at a glance, current activity, per-agent accounting, no cycling overload,
# verbatim words, a spawn seen within a tick. N1 of this docket (2026-10-29)
# extends the same roster to children it could not count.

N18 2026-12-01 [I>V] agent-consumer 3
  need: My tools and agents need the same facts I see, readable by machine, read-only for now; a dead panel must never cost me the facts, only the glance. [I>V]
# The archived ledger's N5 and N10, with N13 (the debug flag) under it;
# ratified 2026-08-23.

N19 2026-12-01 [I>V] operator 4
  need: When Claude Code changes or silences a channel, my views should degrade honestly and never lie; tomorrow's Claude Code must not wedge today's view or fabricate a roster. [I>V]
# The archived ledger's N8 and N14, with N9 and N12 (nothing persisted, no
# maintenance) under it; ratified 2026-08-23.

D286 2026-12-01 [V]
  pre: a session has spawned subagents, some of them by other subagents [V]
  trig: When the sidecar renders the subagents view [V]
  resp: the view is a flat roster, one block per agent with its type, task, age and token count and an activity line under it, a new spawn shown within one redraw tick, and a nested agent holding its own block with a prefix tying it to its parent [V]
  sib: D287
  serves: N17
  touches: none
# subagents-view.feature, scoped 2026-08-23 and confirmed by the owner. The
# file's header carries the rulings in the interviewer's shorthand (R10 to
# R39). The roster shape was chosen over auto-detail, the owner: "risky
# because user [may] experience FOMO", and over a bare roster: "barely tells
# you more than what claude code tells you now".

D287 2026-12-01 [I>V] !
  pre: the session has spawned no subagents [I>V]
  trig: When the sidecar renders the subagents view [I>V]
  resp: the view says there are no subagents and draws no blocks [I>V]
  serves: N17
  touches: D286

D288 2026-12-01 [V]
  pre: Claude dispatched an agent with a description and a long prompt [V]
  trig: When the block renders [V]
  resp: the task column carries the dispatch description, Claude's own words [V]
  sib: D289
  serves: N17
  touches: none
# R10, amended by the owner on 2026-09-02 (the feature file's header; the
# fence's Sanctioned changes): the words are the description, not the prompt.

D289 2026-12-01 [I>V] !
  pre: the dispatch has no description, or neither description nor prompt [I>V]
  trig: When the block renders [I>V]
  resp: the task column takes the head of the prompt on one row within the pane, or the agent's type alone [I>V]
  serves: N17
  touches: D288

D290 2026-12-01 [I>V]
  pre: an agent has written words [I>V]
  trig: When the block renders [I>V]
  resp: the activity line quotes its latest words and marks how old they are [I>V]
  sib: D291
  serves: N17
  touches: none

D291 2026-12-01 [I>V] !
  pre: the agent has written no words yet [I>V]
  trig: When the block renders [I>V]
  resp: the activity line names its latest tool call, or a quiet placeholder when there is none; no words are invented [I>V]
  serves: N17
  touches: D290

D292 2026-12-01 [I>V]
  pre: there are more agents than roster slots [I>V]
  trig: When the view renders [I>V]
  resp: live agents own the slots first, finished agents fill only what is left, newest completion first, and a line counts the agents beyond the slots [I>V]
  sib: none -- the feature file states no failure case for it
  serves: N17
  touches: none
# R15; the leftover order was ruled by the owner on 2026-08-24, per the
# feature file's header.

D293 2026-12-01 [I>V]
  pre: live agents remain beyond the slots [I>V]
  trig: When the overflow line renders [I>V]
  resp: it names the live work among the agents it counts [I>V]
  sib: none -- an edge world of D292, ruled as its own wanted answer
  serves: N17
  touches: D292

D294 2026-12-01 [I>V]
  pre: a finished agent's completion carries Claude's own timestamp [I>V]
  trig: When that time is far enough in the past [I>V]
  resp: the block leaves the roster by itself, keyed to that timestamp and never to when ccr saw it [I>V]
  sib: D295
  serves: N17
  touches: none

D295 2026-12-01 [I>V] !
  pre: a completion carries no timestamp, or a resumed session's transcript holds completions from days ago [I>V]
  trig: When the roster derives [I>V]
  resp: an unstamped finish stays until the session ends, and ancient finishes never reappear [I>V]
  serves: N17
  touches: D294

D296 2026-12-01 [I>V]
  pre: Claude recorded an agent's death as a failure with a reason [I>V]
  trig: When the block renders [I>V]
  resp: the block shows a failure state carrying that reason, never the done mark [I>V]
  sib: none -- the entry is itself the failure case, a crashed agent, ruled
  serves: N17
  touches: none

D297 2026-12-01 [I>V]
  pre: agents are live and the session is alive [I>V]
  trig: When the transcript produces nothing new for the staleness interval [I>V]
  resp: the view marks its facts stale, says how stale, and keeps each block's last known words [I>V]
  sib: D298
  serves: N17 N19
  touches: none
# R22; the interval is a builder-tunable constant.

D298 2026-12-01 [V] !
  pre: the view has gone stale [V]
  trig: When the transcript produces a new event [V]
  resp: the staleness mark is gone within one redraw tick and the blocks resume live words [V]
  serves: N17 N19
  touches: D297
# Recovery was bound on the owner's ruling of 2026-08-24, per the header.

D299 2026-12-01 [I>V]
  pre: the subagents view is showing [I>V]
  trig: When the session exits and drops its sentinel [I>V]
  resp: the panel shows the session-ended screen like any other view [I>V]
  sib: none -- an edge world of D297, ruled as its own wanted answer
  serves: N17
  touches: D297

D300 2026-12-01 [I>V]
  pre: an agent's latest words contain terminal escape sequences [I>V]
  trig: When the block renders [I>V]
  resp: the words appear as plain inert text and the panel redraws normally afterwards [I>V]
  sib: none -- the entry is itself the failure case, hostile text, ruled
  serves: N13 N17
  touches: none

D301 2026-12-01 [V]
  pre: an agent's latest words quote something shaped like a secret [V]
  trig: When the block renders [V]
  resp: those exact characters appear whole and unmasked [V]
  sib: none -- the entry is itself a refusal, masking, ruled
  serves: N17
  touches: none
# Pinned directly on the owner's ruling of 2026-08-24; the archived ledger's
# N11: "Masking would be false comfort."

D302 2026-12-01 [I>V]
  pre: several ccr instances each have their own fan-out [I>V]
  trig: When one instance's sidecar renders the subagents view [I>V]
  resp: every block on it belongs to that instance's own session [I>V]
  sib: none -- the feature file states no failure case for it
  serves: N15 N17
  touches: none

D303 2026-12-01 [I>V]
  pre: the built-in views and any optional or external ones [I>V]
  trig: When the cycle key walks the views from the economy panel [I>V]
  resp: the order is the git pane, the feed, then subagents, and an optional view always follows the built-ins [I>V]
  sib: none -- the feature file states no failure case for it
  serves: N14 N17
  touches: none
# The archived ledger's N7: fourth position, built-ins first, no new keys.

D304 2026-12-01 [I>V]
  pre: the pane is rendering a session's fan-out [I>V]
  trig: When `ccr subagents` runs for that instance [I>V]
  resp: the reading reports every fact the pane shows for every agent, the same staleness, and the same retirements [I>V]
  sib: D305
  serves: N18
  touches: none
# subagent-mirror.feature, scoped 2026-08-23. R12: the door is a command,
# not a file in the state directory.

D305 2026-12-01 [I>V] !
  pre: the session has spawned no subagents [I>V]
  trig: When `ccr subagents` runs [I>V]
  resp: it exits zero with an empty roster [I>V]
  serves: N18
  touches: D304

D306 2026-12-01 [I>V]
  pre: any live instance [I>V]
  trig: When `ccr subagents` runs, any number of times [I>V]
  resp: nothing is written into that instance's state directory [I>V]
  sib: none -- the entry is itself a refusal, writing, ruled
  serves: N18
  touches: none

D307 2026-12-01 [I>V]
  pre: several instances are live [I>V]
  trig: When `ccr subagents` runs with the instance flag [I>V]
  resp: the output begins with the name it resolved [I>V]
  sib: D308
  serves: N15 N18
  touches: none

D308 2026-12-01 [I>V] !
  pre: the instance named does not exist [I>V]
  trig: When `ccr subagents` runs with the instance flag [I>V]
  resp: it exits non-zero and the error stream names the flag and the failure [I>V]
  serves: N15 N18
  touches: D307

D309 2026-12-01 [I>V]
  pre: several live instances each hold a fan-out [I>V]
  trig: When `ccr subagents` runs in its aggregate mode [I>V]
  resp: the reading holds every instance's roster, each labelled with its instance's name [I>V]
  sib: none -- the feature file states no failure case for it
  serves: N18
  touches: none
# R40: aggregation is for the command only; panes stay own-session.

D310 2026-12-01 [I>V]
  pre: any live instance [I>V]
  trig: When `ccr subagents` runs with the debug flag [I>V]
  resp: the output lists every channel read and each one's last event age [I>V]
  sib: none -- the feature file states no failure case for it
  serves: N18 N19
  touches: none
# R34; the archived ledger's N13.

D311 2026-12-01 [I>V]
  pre: the transcript gains records of a shape this ccr has never seen, or records dispatches under the tool's older name [I>V]
  trig: When the roster derives [I>V]
  resp: unknown records contribute nothing and disturb nothing, and both tool names yield the same blocks [I>V]
  sib: D312
  serves: N19
  touches: none
# subagent-channels.feature, scoped 2026-08-23. R35: fail-open parsing.

D312 2026-12-01 [I>V] !
  pre: the transcript is mostly or wholly unrecognised [I>V]
  trig: When the roster derives and redraws fire [I>V]
  resp: each tick still completes on time, and the view tells the empty truth, never invented blocks [I>V]
  serves: N19
  touches: D311

D313 2026-12-01 [I>V]
  pre: channel reporting lives in the stale banner and the debug flag alone [I>V]
  trig: When `ccr doctor` runs [I>V]
  resp: its checks and output are unchanged by this feature [I>V]
  sib: none -- the entry is itself a refusal, ruled
  serves: N19
  touches: none
# R13: doctor gains nothing for channels.

# The owner's directions of 2026-11-30 and 2026-12-01 that the toolchain
# commits on the branch `abdd-toolchain` carried out, recorded here as the
# electives they are. Each is dated the day it was written into the docket.

D314 2026-12-01 [V]
  resp: ccr's minimum Node is the `24` long-term-support line, and Node `22` is dropped [V]
  -> means N1
  why: the owner's direction of `2026-11-30`, "node `22` is about to be deprecated (if not already), move minimum to node `24` lts", with no need under it, recorded as such [V]
  serves: N1
  touches: D98
# The floor is written as 24.16 because that is the lowest Node gherkin-trace
# runs on (D315); the number within the line is the builder's, chosen 2026-11-30.

D315 2026-12-01 [V]
  resp: ccr switches to the full aBDD toolchain: the published gherkin-node-test package in place of the vendored copy, with docketry and gherkin-trace beside it as development dependencies, and the fixes to the feature files and their organisation that the switch calls for [V]
  -> means N1
  why: the owner's direction of `2026-11-30`, "switch over to full aBDD toolchain. this will include some fixes to the current feature files and directory organization", with no need under it, recorded as such [V]
  serves: N1
  touches: D98
# Carried out: committed run manifests for both tiers; `npm run docket` and
# `npm run trace`; treecontext-mcp beside gherkin-trace so it can read the
# journal. Found on the evidence and reported to the owner, not ruled: no
# directory change was warranted. The flat features directory with its
# design tier already matches the sibling projects; moving the design files
# under their product features would have made gherkin-trace link them by
# shared small words, a false trace; the archived pair stays where D99 put it.

D316 2026-12-01 [V]
  resp: the scenarios written before this docket existed are brought under it by transcribing the rulings already on record, each scenario tagged with the entry it proves, and whatever the record does not show as ratified is marked inferred for the owner to ratify [V]
  -> means N1
  why: the owner's choice of `2026-12-01` among three put to them, "Transcribe the record", over a pilot of one family first and over leaving the older scenarios untagged; no need under it, recorded as such [V]
  serves: N1
  touches: D315
# D103 to D313 and N6 to N19 are that transcription.

D317 2026-12-01 [V] signs D316
  resp: the transcription was read by the owner and stands: "it's dense and hard to read but looks generally ok" [V]
  serves: N1
  touches: D316
# The owner's read of D103 to D316 and N6 to N19 on 2026-12-01. A signing,
# not a ratification entry by entry: the slots marked inferred stay marked.

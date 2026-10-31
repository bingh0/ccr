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

# Tool: `ccr subagents` and the sidebar — the two doors onto a roster of mixed kinds.
#
# Produced by the /scope run "children the roster cannot see" (2026-10-29 to
# 2026-10-31). Ruling record: features/DOCKET.md; fence block "Children the
# roster cannot see" in features/OUT-OF-SCOPE.md.
#
# - Cost in both units Claude Code's own records supply: credits from its
#   per-model credits-per-million table, dollars derived from the per-model
#   cost it recorded for the last session; null wherever a source is missing,
#   both null for a headless child (D14; D15 fences the uniform-rate
#   assumption). A `claude -p` child costs as Claude Code's own (D25).
# - Summaries per kind, never combined; no grand total (D19, D20).
# - The pane carries one dim line of foreign kinds under the header, only
#   when a foreign child exists (D45, ratified against objection by D59).
# - `--debug` lists every record read as a channel, foreign ones included
#   (D39), with a reason word when unreadable (D52 amended by D58) and the
#   tool version the reading was measured against (D53).

Feature: The roster's two doors over children of mixed kinds
  As a script or monitoring tool, and as the person watching the sidebar
  I want every child of a session through one machine door and one pane, each kind summed on its own and costed from the records that exist
  So that I can build on ccr's picture instead of re-deriving it from three vendors' files

  @D14
  Scenario: A Claude child costs in both units from Claude Code's own records
    Given a Claude explorer live for 3 minutes with 120000 tokens on Fable
    And Claude Code's credits table rates Fable at 8333 credits per million tokens
    And Claude Code recorded a dollar cost per Fable token for the last session on this machine
    When a script runs `ccr subagents`
    Then the script receives the explorer's credits as 1000
    And the explorer's dollars as about 0.12 marked derived
    And the explorer's burn rate as 40000 tokens per minute

  @D14
  Scenario: A missing source reads null, never zero
    Given a Claude explorer live for 3 minutes with 120000 tokens on a model absent from Claude Code's credits table
    When a script runs `ccr subagents`
    Then the script receives the explorer's credits as null
    And no cost figure for the explorer reads 0

  @D14
  Scenario: A headless child's costs are null in both units
    Given a headless `agy -p` child live for 40 seconds with 9328 tokens from its own transcript
    When a script runs `ccr subagents`
    Then the script receives the agy child's credits as null and its dollars as null
    And the agy child's tokens as 9328

  @D20 @D19 @D1 @D2
  Scenario: Three kinds in one JSON, each summed on its own and no grand total
    Given a Claude explorer live for 3 minutes with 120000 tokens on Fable
    And the agent `w3-default` live inside workflow run `wf_3cfcaff8`
    And a headless `agy -p` child running for 40 seconds whose own transcript holds one finished step of 7634 input and 1694 output tokens
    When a script runs `ccr subagents`
    Then the script receives three agents with the kinds `claude`, `workflow` and `agy`
    And the workflow agent names `wf_3cfcaff8` as its parent
    And the agy child carries 9328 tokens, about 14000 tokens per minute, model unknown and both costs null
    And a `claude` summary block totalling the explorer and the workflow agent with tokens, credits, derived dollars and burn rate
    And an `agy` summary block with its tokens and burn rate and null costs
    And no property anywhere sums tokens, credits or burn across kinds

  @D20
  Scenario: A session with Claude children only reads exactly as today
    Given a session whose only children are two Claude subagents
    When a script runs `ccr subagents`
    Then the script receives the same JSON shape ccr produced for such a session before this feature
    And no `agy` or `codex` summary block is present

  @D25
  Scenario: A claude -p child costs as Claude Code's own and sums into the claude block
    Given Claude ran `claude -p "list the failing tests"` 30 seconds ago and its own transcript under the projects tree holds 5000 tokens on Fable
    When a script runs `ccr subagents`
    Then the script receives that child with the kind `claude-headless`
    And its credits computed from Claude Code's rate for Fable
    And the `claude` summary block includes its 5000 tokens

  @D45 @D59
  Scenario: One dim line of foreign kinds under the header, only when a foreign child exists
    Given a Claude explorer live for 3 minutes with 120000 tokens
    And a codex child with 41000 tokens burning 20000 tokens a minute
    And an agy child with 9328 tokens and no burn known
    When the subagents view renders
    Then the reader sees the dim line "  codex 1 · 41K · 20K/min  agy 1 · 9K" directly under the header
    And the line carries no segment for Claude Code's own agents
    When the codex and agy children have retired
    Then the reader sees no such line

  @D39
  Scenario: --debug lists every record read, foreign ones included, in one shape
    Given a session holding a workflow run, a codex child whose rollout file was found, and an agy child whose conversation fell outside its dispatch window
    When a script runs `ccr subagents --debug`
    Then the script receives the existing channel entries first, in their existing names and order
    And one further entry each for the workflow journal and the codex rollout with name, path, age of the newest event and readable true
    And one entry for the agy conversation with readable false and a null age
    And nothing else in the JSON differs from a run without --debug

  @D58
  Scenario Outline: An unreadable foreign channel names the step of the lookup that stopped
    Given an agy child whose row has shown "?" for tokens for 10 minutes while the tool is plainly running
    And the lookup stopped because <cause>
    When a script runs `ccr subagents --debug`
    Then the script receives the agy channel entry with readable false and the reason <reason>

    Examples:
      | cause                                                                 | reason                      |
      | no conversation's first step falls inside the child's dispatch window | `no-conversation-in-window` |
      | the conversation file is present but not in the measured shape        | `unparsed`                  |
      | the conversation file is gone                                          | `missing`                   |

  @D58
  Scenario: A readable channel carries no reason
    Given an agy child whose conversation was found and parsed
    When a script runs `ccr subagents --debug`
    Then the script receives the agy channel entry with readable true
    And that entry has no `reason` property

  @D53
  Scenario: Record drift reads as unparsed beside the measured version
    Given a newer Antigravity release has moved the per-step token fields in its transcript
    And the installed ccr is unchanged
    When a script runs `ccr subagents --debug`
    Then the script receives the agy child's tokens as "?" and its age from Claude Code's own dispatch record
    And the agy channel entry with the reason `unparsed`
    And that entry carrying `measured 1.4.8` as the version the reading was measured against

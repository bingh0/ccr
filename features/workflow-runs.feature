# Tool: ccr sidecar and `ccr subagents` — dynamic workflow runs in the roster.
#
# Produced by the /scope run "children the roster cannot see" (2026-10-29 to
# 2026-10-31). Ruling record: features/DOCKET.md; fence block "Children the
# roster cannot see" in features/OUT-OF-SCOPE.md.
#
# - A run is one group row headed by its run id, counting what has started
#   and never a total it cannot know; its agents nest under it with the
#   lineage prefix (D12, N5).
# - The row reads `workflow` in the type column and the run id in the task
#   column while live, and takes the recorded name at the finish (D43, D28).
# - The row keeps the run's summed tokens above its agents (D43, D67).
# - Zero agents: the row alone, 0 started (D29). Big runs: the row takes one
#   slot, agents fill the rest live-first, overflow under the row (D30).

Feature: Dynamic workflow runs in the roster
  As someone whose sessions launch dynamic workflow runs
  I want each run shown the way Claude Code itself organizes it, one row for the run and its agents beneath
  So that ccr's picture and the one other tools show are one and the same

  Background:
    Given a Claude Code session with a ccr sidebar on a pane 40 columns wide

  @D12 @D4
  Scenario: A run in flight is one group row with its agents nested under it
    Given a workflow run `wf_3cfcaff8` launched 2 minutes ago with no name in Claude Code's record yet
    And its journal shows 3 agents started, `w1-schema` and `w2-maxturns` finished and `w3-default` still working
    When the subagents view renders
    Then the reader sees one group row headed by `wf_3cfcaff8` saying 3 started
    And under it three blocks carrying the lineage prefix with the labels `w1-schema`, `w2-maxturns` and `w3-default` as their tasks
    And `w1-schema` and `w2-maxturns` are marked done
    And `w3-default` is marked live with its age and its tokens

  @D43 @D67
  Scenario: The live run row at 40 columns
    Given a workflow run `wf_8f3a2c` launched 1 minute ago with 6 agents started and 4 live, 260000 tokens used by its agents together
    And its agent `review:bugs` has 120000 tokens and is reading src/burn.js, its last words 8 seconds old
    When the subagents view renders
    Then the reader sees the row "  ● workflow  wf_8f3a2c         1m  260K"
    And the line under it reads "    6 started · 4 live"
    And the nested block reads "  └ ● review:bugs               1m  120K"
    And its activity row reads "      reading src/burn.js  8s"

  @D29 @D12 @D30
  Scenario Outline: The group row counts what has started, never a total
    Given a workflow run `wf_3cfcaff8` whose journal shows <started> agents started, <live> of them live
    When the subagents view renders
    Then the reader sees the group row saying <started> started
    And the row names no total for the run

    Examples:
      | started | live |
      | 0       | 0    |
      | 3       | 1    |
      | 30      | 12   |

  @D29
  Scenario: A run that has only launched is the row alone
    Given a workflow run launched 4 seconds ago whose journal holds only the launched line
    When the subagents view renders
    Then the reader sees one group row headed by the run id saying 0 started
    And nothing is drawn under the row

  @D28
  Scenario: A finished run takes its recorded name and retires with its last agent
    Given a workflow run `wf_3cfcaff8` whose terminal record names it `review-changes` with 6 agents and the status failed
    When the subagents view renders
    Then the reader sees the group row headed by `review-changes` saying 6 of 6 with the failed glyph
    And each agent under it retires on its own completion clock
    When the last of those agents has retired
    Then the reader sees no row for the run

  @D30
  Scenario: A big run shares the slot budget live-first and names its overflow
    Given a workflow run with 30 agents started and 12 of them live
    And the pane has room for 6 blocks
    When the subagents view renders
    Then the reader sees the group row in one slot and 5 of the run's live agents in the others
    And the overflow line under the row counts the 25 agents not shown and names the run's live work among them

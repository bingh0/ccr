# Tool: ccr sidecar and `ccr subagents` — sessions something else is driving.
#
# Produced by the /scope run "children the roster cannot see" (2026-10-29 to
# 2026-10-31). Ruling record: features/DOCKET.md; fence block "Children the
# roster cannot see" in features/OUT-OF-SCOPE.md.
#
# - A session Claude Code's records say is driven through the SDK gets one
#   dim notice line, "driven by an SDK harness", as the first body line, and
#   the blocks under it render unchanged (D13, D44). No tool is named.
# - The JSON carries a `dispatcher` field directly after `instance`: null for
#   a person-driven session, otherwise the entry point recorded (D31).
# - `--all` means live ccr instances; a session ccr never launched is absent
#   (D40). Lead lines: notice first, summary second, and at least one block
#   always when a child exists (D46 amended by D62).

Feature: Sessions an external dispatcher is driving
  As someone whose sessions are sometimes driven by a harness rather than by me at the terminal
  I want ccr to say so and point me at that tool's own observability
  So that I never mistake ccr's partial picture for the whole one

  Background:
    Given a Claude Code session with a ccr sidebar on a pane 40 columns wide

  @D13 @D44 @D3
  Scenario: The notice is the first body line and the blocks under it are unchanged
    Given the session's transcript records say it is driven through the SDK
    And Claude has dispatched an explorer reading src/feed.js with 30000 tokens and a tester running `npm test` with 12000 tokens, both live
    When the subagents view renders
    Then the reader sees the first body line "  driven by an SDK harness" drawn dim
    And the line names no tool
    And the two agent blocks under it read exactly as they would in a session a person drives

  @D13
  Scenario: A session a person drives shows no notice
    Given the session's transcript records say it is driven from the terminal
    And Claude has dispatched one live explorer
    When the subagents view renders
    Then the reader sees the explorer's block as the first body line
    And no line mentions a dispatcher

  @D31
  Scenario: The JSON names the dispatcher directly after the instance
    Given the session's transcript records say it is driven through the SDK with the entry point `sdk-cli`
    When a script runs `ccr subagents`
    Then the script receives a `dispatcher` object as the property directly after `instance`
    And that object says the session is externally driven and carries the entry point `sdk-cli`
    And that object carries no tool name

  @D31
  Scenario: The JSON carries a null dispatcher for a person-driven session
    Given the session's transcript records say it is driven from the terminal
    When a script runs `ccr subagents`
    Then the script receives `dispatcher` as null directly after `instance`

  @D40
  Scenario: A session ccr never launched is absent from --all
    Given a harness started a Claude Code session through the SDK that no ccr launched, and it has spawned 3 subagents
    And one ccr instance named `west` is live on another session
    When a script runs `ccr subagents --all`
    Then the script receives `west` as the only instance listed
    And nothing in the output refers to the harness session or its 3 subagents

  @D62
  Scenario: Both lead lines come before any block, notice first
    Given the session's transcript records say it is driven through the SDK
    And the session has three live children: a Claude explorer, a codex child and an agy child
    And the pane has room for the header, two lead lines and 2 blocks
    When the subagents view renders
    Then the reader sees "  driven by an SDK harness" as the first body line
    And the foreign-kinds summary line as the second
    And 2 blocks under them, live-first

  @D62
  Scenario: The smallest pane keeps one block and lets the lead lines go
    Given the session's transcript records say it is driven through the SDK
    And the session has one live codex child
    And the pane has room for the header and 1 block only
    When the subagents view renders
    Then the reader sees the codex child's block
    And neither the notice line nor the summary line is drawn
    And the overflow line counts the two lead lines displaced

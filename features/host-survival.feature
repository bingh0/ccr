# Tool: ccr — what already works must survive the roster's new children.
#
# Produced by the /scope run "children the roster cannot see" (2026-10-29 to
# 2026-10-31). Ruling record: features/DOCKET.md; fence block "Children the
# roster cannot see" in features/OUT-OF-SCOPE.md.
#
# - ccr is Claude Code first (D32, structural). The economy screen, the status
#   line, the burn model and `ccr economy --json` are byte for byte unchanged
#   by any codex or agy child (D33). Per-vendor economy lines and a
#   vendor-neutral tool are declined (D34, D35).
# - The rotation, `ccr doctor` and `ccr resume` are unchanged (D47).

Feature: The host survives the roster's new children
  As someone who already relies on ccr's economy screen, rotation, doctor and resume
  I want every one of them to read exactly as before when my sessions hold codex, agy or workflow children
  So that each quantity ccr shows keeps its one meaning, Claude Code's usage against my Anthropic windows

  Background:
    Given a Claude Code session with a ccr sidebar
    And the session holds a live codex child with 41000 tokens and a live agy child with 9328 tokens

  @D33
  Scenario: The economy screen is byte for byte what it would be without the foreign children
    When the sidecar renders the economy view
    Then the reader sees the same bytes the economy view renders for this session with those two children absent

  @D33
  Scenario: The status line is byte for byte what it would be without the foreign children
    When the status line renders
    Then the reader sees the same bytes the status line renders for this session with those two children absent

  @D33
  Scenario: The economy JSON carries no foreign token
    When a script runs `ccr economy --json`
    Then the script receives the same JSON it receives for this session with those two children absent
    And no property anywhere in it counts the 41000 or the 9328 tokens

  @D47
  Scenario: Cycling reaches every view in the same order with the same keys
    Given one external pane is configured
    When the user presses F3 five times from the economy view
    Then the reader sees economy, git, feed, subagents and the external pane in that order and arrives back at economy
    And only the subagents view holds more rows than before

  @D47
  Scenario: Doctor reports nothing about foreign records
    When the user runs `ccr doctor`
    Then the reader sees no line mentioning codex, Antigravity or agy
    And the report is the same as for a session without those children

  @D47
  Scenario: Resume ranks sessions by Claude Code cost alone
    Given this session has 200000 Claude Code tokens and another session has 150000 Claude Code tokens and no foreign children
    When the user runs `ccr resume`
    Then the reader sees this session ranked by its 200000 tokens
    And neither the 41000 nor the 9328 foreign tokens enter any session's figure

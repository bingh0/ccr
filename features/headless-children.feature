# Tool: ccr sidecar and `ccr subagents` — headless CLI children in the roster.
#
# Produced by a /scope interview, run "children the roster cannot see",
# 2026-10-29 to 2026-10-31 (scope 5.2.0, docketry 0.1.0). The ruling record is
# features/DOCKET.md; every scenario tag below is a docket id. The fence is the
# block "Children the roster cannot see" in features/OUT-OF-SCOPE.md.
#
# Rulings encoded here, in the interviewer's shorthand:
# - A child is counted when any simple command in Claude's shell call is
#   `codex exec`, `agy -p`, `agy --print` or `claude -p` with a prompt (D23,
#   widened by D65); a mere mention is not a child (D24).
# - Statistics come best-effort from the tool's own records (D16); agy's
#   conversation is found by the dispatch window across the brain tree, the
#   directory map only a hint (D18 amended by D56); unknown is never zero.
# - Finish: foreground on the tool result's exit status, a timeout reads
#   failed; background on the completion record (D22 amended by D60).
# - Foreign strings get the one rule every Claude Code string gets (D36).
# - Renders are at the sidebar's measured width of 40 columns (D42).

Feature: Headless CLI children in the roster
  As someone whose Claude Code sessions hand work to codex and Antigravity
  I want those children in the same roster as Claude's own subagents, with what each has burned read from that tool's own records
  So that the observability ccr gives Claude subagents covers the way my sessions actually fan out

  Background:
    Given a Claude Code session with a ccr sidebar on a pane 40 columns wide

  @D16
  Scenario: A running codex child reads its tokens from codex's own record
    Given Claude ran the shell command `codex exec "map the auth flow before touching tests"` 40 seconds ago and it is still running
    And codex's rollout record for that run reports 41000 tokens so far
    When the subagents view renders
    Then the reader sees one block of kind codex with the task "map the auth flow before touching tests" and the age 40s
    And that block's token count reads 41000

  @D16
  Scenario: A codex child with no matching record reads unknown, never zero
    Given Claude ran the shell command `codex exec "map the auth flow before touching tests"` 40 seconds ago and it is still running
    And no codex rollout record matches that run
    When the subagents view renders
    Then the reader sees that block's token count as "?"
    And the block's activity line reads "no record found"
    And no figure on the block reads 0

  @D56
  Scenario: An agy child's conversation is found by its dispatch window, not the directory map
    Given Claude ran the shell command `agy -p "summarize the failing CI lane"` at 10:00:00 and it is still running
    And Antigravity's brain tree holds a conversation whose first step is stamped 10:00:02 with 9328 tokens
    And Antigravity's directory map names a different conversation for this directory
    When the roster fills the child's statistics
    Then the child's token count reads 9328
    And the child's model reads unknown

  @D57
  Scenario: Two sessions in one directory never borrow each other's agy conversation
    Given session A ran `agy -p "plan"` at 10:00:00 and session B ran `agy -p "plan"` at 10:00:20 from the same directory
    And Antigravity's brain tree holds a conversation whose first step is stamped 10:00:02 and another stamped 10:00:22
    When session A's roster fills its agy child's statistics
    Then session A's child carries the tokens of the 10:00:02 conversation
    And session A's roster shows nothing from the 10:00:22 conversation

  @D66
  Scenario: Two identical dispatches claim conversations in start order
    Given Claude ran `agy -p "plan"` at 10:00:00 and again at 10:00:02, both still running
    And Antigravity's brain tree holds conversations whose first steps are stamped 10:00:01 with 500 tokens and 10:00:03 with 700 tokens
    When the roster fills the two children's statistics
    Then the child dispatched at 10:00:00 carries 500 tokens
    And the child dispatched at 10:00:02 carries 700 tokens

  @D66
  Scenario: More dispatches than conversations leaves the unmatched child without a record
    Given Claude ran `agy -p "plan"` at 10:00:00 and again at 10:00:02, both still running
    And Antigravity's brain tree holds one conversation whose first step is stamped 10:00:01
    When the roster fills the two children's statistics
    Then the child dispatched at 10:00:00 carries that conversation's tokens
    And the child dispatched at 10:00:02 reads "no record found"

  @D65 @D25
  Scenario Outline: A dispatch counts wherever the tool is a command in the line
    Given Claude ran the shell command <command> and it is still running
    When the subagents view renders
    Then the reader sees one block of kind <kind> with the task <task>

    Examples:
      | command                                              | kind            | task                              |
      | `cd ~/proj && agy -p "summarize the failing CI lane"` | agy             | "summarize the failing CI lane"   |
      | `FOO=1 codex exec "rewrite the tests"`               | codex           | "rewrite the tests"               |
      | `npx codex exec "lint"`                              | codex           | "lint"                            |
      | `timeout 600 agy -p "plan"`                          | agy             | "plan"                            |
      | `claude -p "list the failing tests"`                 | claude-headless | "list the failing tests"          |

  @D24
  Scenario Outline: A mere mention of a tool is not a child
    Given Claude ran the shell command <command>
    When the subagents view renders
    Then the reader sees no block for that command

    Examples:
      | command                     |
      | `codex exec --help`         |
      | `echo "try agy -p later"`   |
      | `grep "agy -p" notes.md`    |

  @D60
  Scenario: A foreground child killed at the shell timeout reads failed
    Given Claude ran `codex exec "rewrite every test"` in the foreground and Claude Code's shell tool killed it at its 2 minute timeout
    When Claude Code records that tool result
    Then the reader sees the block marked with the failed glyph
    And the block's activity line reads "timed out"

  @D60
  Scenario: A background child stays live past its tool result and finishes on the completion record
    Given Claude ran `agy -p "plan the migration"` in the background and the tool result returned at once with a task id
    When the subagents view renders before any completion record exists
    Then the reader sees the block live with its age
    When Claude Code records the task's completion with exit 0
    Then the reader sees the block marked with the done glyph

  @D60
  Scenario: A headless child that exits non-zero reads failed with its last error line
    Given Claude ran `codex exec "map the auth flow"` in the foreground for 1 minute 12 seconds
    When Claude Code records the tool result with exit 2 and the last error line "error: no such directory src/auth"
    Then the reader sees the block marked with the failed glyph
    And the block's activity line reads "error: no such directory src/auth"
    And the block retires on the clock keyed to that tool result's timestamp

  @D26
  Scenario: A long-running child shows how long its own record has been quiet
    Given Claude ran `codex exec "port the parser"` 2 hours ago and the shell call has not returned
    And codex's rollout record for that run last changed 40 minutes ago at a step named "cargo test"
    When the subagents view renders
    Then the reader sees the block live with the age 2h
    And the block's activity line names the step "cargo test" with a quiet time of 40m

  @D42
  Scenario: The headless child's row at 40 columns
    Given Claude ran `codex exec "rewrite every test in test/ to use node:test and drop mocha"` 2 minutes ago and codex's record is at step 6 with 41000 tokens, last step "cargo test" 12 seconds ago
    And Claude ran `agy -p "summarize the failing CI lane"` 2 minutes ago and no record matches it
    When the subagents view renders
    Then the reader sees the head row "  ● codex  rewrite every test …  2m  41K"
    And the activity row under it reads "    step 6 · cargo test  12s"
    And the reader sees the head row "  ● agy  summarize the failing C…  2m  ?"
    And the activity row under it reads "    no record found"

  @D36
  Scenario Outline: A foreign record's text gets the rule every Claude Code string gets
    Given a codex rollout record whose task line <hostile>
    When the roster reads that record
    Then the rendered row and the JSON carry no character that moves the cursor or hides a byte
    And the task text shown is at most 512 characters long

    Examples:
      | hostile                                                        |
      | begins with an escape sequence that would repaint the pane     |
      | holds a zero-width mark in its middle                          |
      | runs to 20000 characters                                       |

  @D37
  Scenario: A foreign escape sequence never reaches the pane or the JSON
    Given a codex rollout record whose task line begins with an escape sequence that would repaint the pane
    When the roster reads that record
    Then the reader sees no escape sequence in the pane
    And a script reading `ccr subagents` receives no escape sequence in the JSON

  @D51
  Scenario: A half-written rollout line is skipped and the file is never touched
    Given codex is still writing its rollout record and its last line is cut mid-JSON at the moment ccr reads it
    And the newest complete line of that record reports 41000 tokens at step 6
    When the roster fills the codex child's statistics
    Then the block carries 41000 tokens and step 6
    And ccr has not written to, locked or renamed that rollout file

  @D54
  Scenario: A large unchanged record is not re-read on the next tick
    Given a codex child whose rollout record has grown to 50 MB
    And that record's size and modification time have not changed since the last tick
    When the roster ticks
    Then ccr reads nothing from that record on this tick
    And the block keeps its last figures with its age advanced

  @D54
  Scenario: A record that could not be read in time keeps its last figures
    Given a session with 4 workflow runs totalling 120 agents, a codex child and an agy child
    And the codex child's record could not be read before the tick ended
    When the roster ticks
    Then the reader sees the pane redrawn on this tick
    And the codex child's block keeps its last figures with its age advanced

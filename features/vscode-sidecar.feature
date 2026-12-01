# Tool: src/launch-vscode.js  (VS Code integrated-terminal split launcher)
# Spec: §10  |  Acceptance: §10.1–10.6
# A shell process cannot trigger VS Code's terminal split itself, so `ccr` wires
# everything AROUND it: runs Claude in the current pane and hands the user a
# clipboard-copied one-liner for the split pane. Not Windows-only — the same path
# serves macOS/Linux VS Code users (opt-in via CCR_VSCODE=1, since tmux already
# works there).

Feature: VS Code split-terminal sidecar
  As a VS Code user running `ccr` in the integrated terminal
  I want the sidecar wired up with a one-paste split
  So that I get the live sidebar without a separate window or WSL

  Background:
    Given `ccr` is running inside a VS Code integrated terminal
    And `claude` is resolvable on PATH

  @AC10 @D204
  Scenario: Bare `ccr` runs Claude in the current pane and shows the split steps
    When I run "ccr"
    Then Claude starts in the current pane via `claude --settings <temp-file>`
    And a prominent banner shows the split keybinding and the sidecar one-liner
    And the process exits with Claude's exit code

  @AC10 @D204
  Scenario Outline: The split keybinding matches the platform
    When I run "ccr" on "<os>"
    Then the banner shows the split keybinding "<key>"

    Examples:
      | os      | key          |
      | macOS   | Cmd+\        |
      | Windows | Ctrl+Shift+5 |
      | Linux   | Ctrl+Shift+5 |

  @AC10 @D204
  Scenario: The sidecar one-liner carries the state dir and is copied to the clipboard
    When I run "ccr"
    Then the sidecar one-liner targets the resolved state dir by argument
    And it is copied to the clipboard via an OSC 52 escape

  # This host binds no key of its own, and its split leaves both panes running a
  # foreground process — so there is not even a free prompt to type
  # `ccr cycle-view` into. The pasted command therefore brings its own key
  # reader (src/sidecar-keys.js); under tmux the launcher binds F3 instead.
  @AC10 @D205
  Scenario: The one-liner brings its own cycle key, since this host binds none
    When I run "ccr"
    Then the sidecar one-liner asks for the key reader
    And the banner names the keys that cycle the views

  @AC10 @D206
  Scenario: Exiting Claude flips the sidecar to the session-ended state
    When I run "ccr" and Claude exits
    Then the "exited" sentinel is dropped in the state dir
    And the temp settings file is cleaned up

  @AC10 @D204
  Scenario: `ccr sidecar --hint` reprints the steps without launching Claude
    When I run "ccr sidecar --hint"
    Then a banner with the split steps is printed
    And no Claude process is started

  # Relaunch dedupe: an attached sidecar (fresh heartbeat, see src/sidecar.js)
  # picks the new session up by itself once the exited sentinel is cleared —
  # re-prompting the split every launch is what piled up duplicate panes.
  @AC10 @D207
  Scenario: Relaunching while a sidecar is attached reuses it instead of prompting again
    Given a live sidecar is already attached to the state dir
    When I run "ccr"
    Then a short note says the attached sidecar picks this session up
    And no split banner is printed
    And nothing is copied to the clipboard

  @AC10 @D208
  Scenario: A stale heartbeat never suppresses the split banner
    Given a sidecar heartbeat that stopped beating
    When I run "ccr"
    Then a prominent banner shows the split keybinding and the sidecar one-liner

  # Takeover (drives src/sidecar.js run()): even if the user pastes the
  # one-liner twice, the panes converge to a single live panel.
  @AC10 @D209
  Scenario: Pasting a second sidecar converges to a single live panel
    Given a sidecar is running in a pane
    When a newer sidecar claims the same state dir
    Then the older pane paints a hand-off note and exits
    And the newer sidecar's heartbeat is left in place

  @AC10 @D210
  Scenario: `ccr <profile>` targets the CCS profile state dir
    Given `ccs` is resolvable on PATH
    And the CCS profile directory for "c1" exists
    When I run "ccr c1"
    Then Claude starts via `ccs c1 --settings <temp-file>`
    And the sidecar one-liner targets the "~/.ccr/instances/1" state dir

  # The statusline subprocess (a grandchild via Claude) resolves its state dir
  # from CCR_STATE_DIR — the launcher must thread it into the spawn, or a
  # profile session snapshots into another instance's dir: its own sidecar
  # starves and a concurrently running session (e.g. personal + work accounts
  # at once) gets its state dir clobbered by the other account.
  @AC10 @D210
  Scenario: Claude inherits the profile's state dir so two accounts never mix
    Given `ccs` is resolvable on PATH
    And the CCS profile directory for "c1" exists
    When I run "ccr c1"
    Then Claude's environment carries CCR_STATE_DIR = the "~/.ccr/instances/1" state dir

  @AC10 @D211
  Scenario: Unknown CCS profile errors clearly and starts nothing
    Given `ccs` is resolvable on PATH
    And the CCS profile directory for "nope" does not exist
    When I run "ccr nope"
    Then stderr explains the profile was not found
    And no Claude process is started

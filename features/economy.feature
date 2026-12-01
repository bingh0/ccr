# Acceptance criteria for the economy screen: readability, intuitiveness, the
# API degrade case, the binding-window ("the wall") logic, and the classic-rock
# theme gating.
# Steps drive the real renderer (src/render/economy.js) with a normalized view.

Feature: Economy screen readability and intuitiveness
  As a Claude Code user on a subscription plan
  I want one glanceable screen that tells me when I'll hit the limit and whether to clear
  So that I can pace a session without doing token math in my head

  Background:
    Given a subscription session on model "Opus 4.8" with a 1.0M context window
    And the 5h window is 70% used and resets in 3h20m
    And the weekly window is 18% used and resets in 5d10h
    And the live context is 262K tokens

  # --- Hero metric: the one number that matters (R2, I5) ---

  @D133
  Scenario: The time until the limit is the hero, not the percentage rate
    When the economy screen renders
    Then the most prominent line shows the time remaining until the binding limit
    And the screen does not headline a percentage-per-minute burn rate
    And the time figure reads as remaining budget, not as percentage used

  # --- The clear decision in plain language (I1) ---

  @D134
  Scenario: The clear decision is stated as an outcome, not as jargon
    Given the projected post-clear context baseline is 14K tokens
    When the economy screen renders
    Then the clear line states how many more minutes clearing now would buy
    And it shows the context drop "262K → 14K"
    And the screen does not require the reader to know what "ROI" means

  @D135
  Scenario: When context is already near baseline, clearing is not advised
    Given the live context is 16K tokens
    And the projected post-clear context baseline is 14K tokens
    When the economy screen renders
    Then the clear line says there is little to gain from clearing

  # --- No duplicate meters (R1) ---

  @D136
  Scenario: Each rate meter appears exactly once
    When the economy screen renders
    Then the 5h window meter appears exactly once
    And the context meter appears exactly once
    And the weekly window meter appears exactly once

  # --- Meter bars stay in one column regardless of the horizon magnitude ---

  @D137
  Scenario: A barely-used window keeps its meter bar aligned with the others
    # A near-zero burn rate makes time-to-exhaust explode (e.g. "665d"); that
    # figure must not overflow its column and shove the meter out of line.
    Given the weekly window is 1% used and resets in 6h40m
    When the economy screen renders
    Then the 5h and weekly meter bars start in the same column

  # --- Narrow panes: the screen fits the sidebar it is drawn in ---
  # Reported from Windows Terminal: "ccr doesn't display how long before it
  # resets — just the projected time and the bar + %". The reset was never
  # missing. The sidebar is 34% of the terminal less one column — 39 at the
  # 120-column default — while the wall row is 54 wide, and the frame clamps
  # each line to the pane with no ellipsis. So the RIGHTMOST field went first,
  # and the rightmost field is the reset time. Not a Windows fault: tmux splits
  # to the same 34%.
  #
  # The rule: nothing the screen chose to show is dropped by the edge. Where a
  # row cannot hold its reset time, the reset time moves UNDER the row; where
  # the pane is narrower still, the label column narrows before any meter,
  # figure or verdict is touched.

  @D138
  Scenario: A narrow pane moves the reset time under the row rather than off the edge
    Given the pane is 40 columns wide
    When the economy screen renders
    Then every line of the economy screen fits in 40 columns
    And the 5h row still shows "resets 3h20m"
    And the weekly row still shows "resets 5d10h"
    And the 5h and weekly meter bars start in the same column
    And the clear line states how many more minutes clearing now would buy

  @D139
  Scenario: A wide pane keeps the reset time on the row itself
    Given the pane is 80 columns wide
    When the economy screen renders
    Then the 5h meter line itself ends with "resets 3h20m"

  @D138
  Scenario: A narrow pane keeps the verdict when the hero line will not fit
    Given the 5h window is 10% used and resets in 1h00m
    And the weekly window is 5% used and resets in 2d
    And the pane is 40 columns wide
    When the economy screen renders
    Then every line of the economy screen fits in 40 columns
    And the hero line reads "within limits"

  @D138
  Scenario: A very narrow pane shortens the label column before anything else
    Given a Sonnet-only weekly bucket is 40% used and resets in 2d
    And the pane is 40 columns wide
    When the economy screen renders
    Then every line of the economy screen fits in 40 columns
    And the "weekly · Sonnet" row still shows "resets 2d"

  # --- Used vs remaining are labelled (R3) ---

  @D136
  Scenario Outline: Percentage meters are labelled as "used"
    When the economy screen renders
    Then the "<meter>" line is labelled as used, not left
    And any time figure labelled "left" or "until" refers to remaining budget

    Examples:
      | meter  |
      | 5h     |
      | weekly |

  # --- Plain-language labels, no opaque jargon (I2, I4) ---

  @D136
  Scenario: Cache-read is not labelled with insider terms
    When the economy screen renders
    Then the screen does not contain the label "re-read"
    And cache efficiency, if shown, uses a self-evident word like "cached"

  # --- The wall: which window binds, in plain language ---

  @D140
  Scenario: The binding window is marked as the wall
    When the economy screen renders
    Then the binding window is marked "the wall"

  # --- Graceful handling of any plan's buckets (grandfathered Pro / Pro / Max) ---

  @D140
  Scenario: A model-scoped (Sonnet-only) weekly bucket is surfaced as its own wall
    Given a Sonnet-only weekly bucket is 95% used and resets in 2d
    When the economy screen renders
    Then a "weekly · Sonnet" meter is shown

  @D141
  Scenario: A plan exposing only one bucket still renders
    Given the only bucket present is the 5h window at 80% used resetting in 1h00m
    When the economy screen renders
    Then the screen renders without error
    And the 5h window meter appears exactly once

  # --- Classic-rock theme: default plain, "mary" easter egg ---

  @D142
  Scenario: The default theme uses plain, accessible language
    When the economy screen renders
    Then the screen does not use the phrase "bad moon rising"

  @D142
  Scenario: The mary interface switch enables the CCR vocabulary
    Given the mary interface is enabled
    And the 5h window is 90% used and resets in 4h00m
    When the economy screen renders
    Then the screen uses the phrase "bad moon rising"

  # --- One used%, always the whole number Claude's own /usage shows ---
  # 0.5 surfaced an extra truncated decimal inside the critical zone, on the
  # argument that near the wall the next tenth is a decision input. Withdrawn in
  # 0.6.2 (owner ruling): the decimal widened the whole used% column by two
  # columns, and two columns is exactly what a 39-column sidebar has to give up.
  # What it gave up was the reset time at the row's right edge — so the price of
  # the tenth was the answer to "how long until this clears?". The figure is now
  # always the same floored whole number /usage reports, at every reading.

  @D143
  Scenario Outline: The used% is the whole number, never a decimal
    Given the 5h window's raw used_percentage is <pct>, resetting in 2h00m
    When the economy screen renders
    Then the 5h meter reads "<shown>% used"

    Examples:
      | pct   | shown |
      | 92.40 | 92    |
      | 95.04 | 95    |
      | 98.76 | 98    |
      | 99.99 | 99    |

  # --- Freshness: a figure that stopped moving must stop claiming to be live ---
  # The snapshot only refreshes per chat round, so a precise figure can sit frozen
  # while you are away. The "updated …" note that says why belongs to the sidecar
  # (features/liveness.feature); what this screen owes is that the number itself
  # stops reading as current. Dimmed, never blanked — the last-known value is
  # still the most useful thing on the screen.

  @D144
  Scenario: A stale snapshot dims the used% so it reads as last-known, not live
    Given the 5h window's raw used_percentage is 98.76, resetting in 2h00m
    And the snapshot was captured 6 minutes ago
    When the economy screen renders
    Then the used% figure is shown dimmed, not as a live value

  # The discriminating half of the pair: without it a renderer that dimmed
  # unconditionally would pass the scenario above while asserting nothing.

  @D145
  Scenario: A fresh snapshot leaves the used% undimmed
    Given the 5h window's raw used_percentage is 98.76, resetting in 2h00m
    When the economy screen renders
    Then the used% figure is not dimmed

  # --- Graceful degrade for API users (decision: subscription-only) ---

  @D146
  Scenario: An API session with no rate-limit meter degrades gracefully
    Given an API session with no five_hour or seven_day rate limit
    And the session cost so far is 4.20 USD
    When the economy screen renders
    Then the screen does not crash or render an empty panel
    And it states that window economy is for subscription plans
    And it still shows the session cost "$4.20"
    And it shows no fabricated burn rate or time-to-limit

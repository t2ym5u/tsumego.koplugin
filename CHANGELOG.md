# Changelog

All notable changes to this project will be documented in this file.

## [1.2.2] - 2026-12-09

### Changed
- Picks up game-common 1.26.0: countdowns and timers measure fractions of a
  second (a round ends on time), and in the board zoom several short drags
  add up.

## [1.2.1] - 2026-12-09

### Changed
- Picks up game-common 1.25.0: board zoom with clue bands on every side,
  board refreshes through the screen.
- Thick grid lines from the shared Display setting (title-bar menu →
  Display) now reach the grid lines and the board's edges. Thin grid lines
  draw exactly as before.

## [1.2.0] - 2026-12-09

### Added
- Daily Challenge (menu, and the Dashboard's daily rotation): the same
  problem for everyone today, from the whole bank. Chosen again later in the
  day, it comes back as you left it, also after other problems in between;
  solving it without help ticks the Dashboard's Daily Challenge.
- Records (menu → Records): problems solved, best time per difficulty and
  the streak of days with a problem solved, without a hint or the solution.

### Changed
- Picks up game-common 1.24.0: the shared Display setting (larger text,
  thicker grid lines, landscape controls on the left), Records and Daily
  Challenge solves, board zoom where cells are small.


## [1.1.10] - 2026-12-09

### Changed
- Picks up game-common 1.23.0: timers and play time stop while the reader
  sleeps, and a saved game that can no longer be read offers to start a new
  one instead of keeping the game from opening.

## [1.1.9] - 2026-12-09

### Changed
- Picks up game-common 1.22.1: the category table knows the games released
  on 2026-11-30. No change to this game.

## [1.1.8] - 2026-11-30

### Changed
- Picks up game-common 1.22.0: grid topology and hexagon drawing for the new
  board variants, and the Daily Challenge's board of the day. No change to
  this game.

## [1.1.7] - 2026-11-24

### Changed
- Picks up game-common 1.20.0: a deferred action no longer runs once the
  game is closed or a new game has started, and the game is saved a few
  seconds after a move instead of after every one, and at once on close,
  suspend or power-off.

## [1.1.6] - 2026-11-24

### Changed
- Picks up game-common 1.19.0: with the Dashboard installed, the title bar's
  close icon becomes a house that goes back to it.

## [1.1.5] - 2026-11-24

### Changed
- Picks up game-common 1.18.0: a status line cut off with "…" opens in full
  when tapped, so a long hint can be read.

## [1.1.4] - 2026-11-18

### Changed
- Picks up game-common 1.17.0 (a board redraw fix used by chess, binairo and
  tatami; no change in this game).

## [1.1.3] - 2026-11-12

### Changed
- Picks up game-common 1.16.0: games for two readers (new Two readers
  category) and the shared Start / Join dialog.

## [1.1.2] - 2026-11-04

### Fixed
- A game no longer crashes when an outdated plugin is installed alongside:
  shared modules left behind by an older plugin are replaced by this
  plugin's own copy instead of being used as they are.

## [1.1.1] - 2026-11-04

### Changed
- Uses less memory: the game loads when you open it, not when KOReader
  starts, so it no longer takes memory or startup time while unplayed.
- Uses less memory: the problem bank loads when the game opens and is freed
  when it closes.

## [1.1.0] - 2026-11-03

### Added
- 91 new problems: Medium grows from 57 to 94 and Hard from 37 to 91
  (298 problems in all). Like the others, every one is generated and proven
  by the exhaustive life-and-death solver, with exactly one correct first
  move, and re-proven by the test suite.
- Your progress is kept: the existing problems stay where they were and the
  new ones come after them in each level.

## [1.0.2] - 2026-11-02

### Changed
- Picks up game-common 1.10.0: the shared Tools → Games menu also lists
  the games' new "· multiplayer" entries under Party & quiz.

## [1.0.1] - 2026-11-02

### Changed
- Listed under **Tools → Games**, grouped by category, instead of its own
  entry in the Tools menu (game-common 1.9.1).

## [1.0.0] - 2026-10-30

### Added
- Go life-and-death problems in the corner of a 19×19 board: "Black to kill"
  and "Black to live", Black always to play, White answering from a stored
  solution tree.
- A bank of problems generated and proven offline by an exhaustive
  life-and-death solver (`solver.lua`): exactly one correct first move, every
  stored answer and refutation proven, ko and seki handled conservatively.
  The tests re-prove every problem.
- Three levels by the length of the main line (Easy, Medium, Hard) and
  progress per level.
- Two-tap hint, numbered solution diagram, undo, retry, next/previous
  problem, timer, auto-save.

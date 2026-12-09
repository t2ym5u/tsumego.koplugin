-- Daily Challenge: today's problem is the same for everyone (DailySeed.pick
-- over the bank), another one tomorrow, a problem started today comes back
-- as it was left, and its solve is reported to the Dashboard as the Daily
-- Challenge; a hint or the solution keeps it out.
local DIR = debug.getinfo(1, "S").source:sub(2):match("(.*[/\\])") or "./"
local H = dofile(DIR .. "test_screen_harness.lua")

describe("Tsumego Daily Challenge", function()
    local Bank

    setup(function()
        H.setup(DIR)
        Bank = dofile(DIR .. "bank.lua")
        -- the screen's own copy, so both read the same problems
        Bank = package.loaded[DIR .. "bank"] or Bank
    end)
    teardown(function() H.teardown() end)
    before_each(function() H.stats_rows = {} end)

    local DAY = 2026343

    -- Plays the main line, as a player who knows it (no hint taken).
    local function solve(s)
        for _ = 1, 20 do
            if s.board.status ~= "playing" then break end
            local step = s.board:findHint()
            s:onCellAction(step.r, step.c)
        end
    end

    it("deals the same problem all day, another one the next day", function()
        local a, b, c
        H.onDay(DAY, function() a = H.screen("tsumego"); a:onDailyGame() end)
        H.onDay(DAY, function() b = H.screen("tsumego"); b:onDailyGame() end)
        H.onDay(DAY + 1, function() c = H.screen("tsumego"); c:onDailyGame() end)
        assert.are.equal(a.board.problem.id, b.board.problem.id)
        assert.are_not.equal(a.board.problem.id, c.board.problem.id)
        assert.are.equal(DAY, a.daily)
    end)

    it("draws from the whole bank across days", function()
        local levels = {}
        for d = 0, 400 do
            H.onDay(2026001 + d, function()
                local s = H.screen("tsumego")
                levels[Bank.levelOf(s:dailyProblem(2026001 + d))] = true
            end)
        end
        assert.is_true(levels[1] and levels[2] and levels[3])
    end)

    it("comes back as it was left after another problem, and is not dealt again", function()
        H.onDay(DAY, function()
            local s = H.screen("tsumego")
            s:onDailyGame()
            local id = s.board.problem.id
            local step = s.board:findHint()
            s:onCellAction(step.r, step.c)
            local history = table.concat(s.board.history, ",")
            if s.board.status ~= "playing" then history = history .. "!" end
            s:onNext()
            assert.is_nil(s.daily)
            s:onDailyGame()
            assert.are.equal(id, s.board.problem.id)
            local again = table.concat(s.board.history, ",")
            if s.board.status ~= "playing" then again = again .. "!" end
            assert.are.equal(history, again)
            local same = s.board
            s:onDailyGame()
            assert.are.equal(same, s.board)
        end)
    end)

    it("reopens on today's problem after the game is closed", function()
        H.onDay(DAY, function()
            local s, p, store = H.screen("tsumego")
            s:onDailyGame()
            local s2 = H.screen("tsumego", p, store)
            assert.are.equal(DAY, s2.daily)
            assert.are.equal(s.board.problem.id, s2.board.problem.id)
        end)
    end)

    it("reports today's problem solved as the Daily Challenge, once", function()
        H.onDay(DAY, function()
            local s, _, store = H.screen("tsumego")
            s:onDailyGame()
            solve(s)
            assert.are.equal("solved", s.board.status)
            local PuzzleStats = require("puzzle_stats")
            assert.are.equal(1, store.puzzle_records.daily)
            assert.are.equal(PuzzleStats.dayOfSeed(DAY), H.stats_rows.tsumego.daily_day)
            s:onNext()
            s:onDailyGame()
            s:updateStatus()
            assert.are.equal(1, store.puzzle_records.solved)
        end)
    end)

    it("does not count today's problem solved with a hint", function()
        H.onDay(DAY, function()
            local s, _, store = H.screen("tsumego")
            s:onDailyGame()
            s:onHint()
            s:onHint()
            solve(s)
            assert.are.equal("solved", s.board.status)
            assert.is_nil(store.puzzle_records)
            assert.is_nil(H.stats_rows.tsumego)
        end)
    end)

    it("an ordinary problem is not a daily", function()
        local s, _, store = H.screen("tsumego")
        s:onNext()
        solve(s)
        assert.are.equal(1, store.puzzle_records.solved)
        assert.is_nil(store.puzzle_records.daily)
        assert.is_nil(H.stats_rows.tsumego)
    end)
end)

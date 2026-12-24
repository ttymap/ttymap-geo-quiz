local t = require "ttymap.test"

local function start(mode)
    math.random = function() return 1 end -- the first city: Tokyo
    require "plugin.geo_quiz"
    t.keys(":", "Geo quiz · " .. mode, "Enter")
end

local function has(text)
    return t.screen():find(text, 1, true) ~= nil
end

describe("geo quiz", function()
    it("asks for a city and its country in easy mode", function()
        start("easy")
        assert(has("Find this city · easy"))
        assert(has("Tokyo"))
        assert(has("Japan"))
        assert(has("Time: 30 s"))
    end)

    it("hides the country in hard mode", function()
        start("hard")
        assert(has("Find this city · HARD"))
        assert(has("Tokyo"))
        assert(not has("Japan"))
    end)

    it("scores 0 km for a guess right on the city", function()
        start("easy")
        ttymap.map.set_camera({ lon = 139.69, lat = 35.69 })
        t.step()
        t.keys("Enter")
        assert(has("Target:    Tokyo, Japan"))
        assert(has("Distance:  0 km"))
        assert(has("Total: 0 km / 1 round"))
    end)

    it("locks the guess when time runs out", function()
        start("easy")
        t.step(31, 1)
        assert(has("Result"))
        assert(has("Time used: 30.0 s"))
    end)

    it("closes on q", function()
        start("easy")
        t.keys("q")
        assert(not has("Find this city"))
    end)
end)

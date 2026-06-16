--
-- Polyline that expands to a new point
-- on each tick.
--
-- Example usages of
--  - Screen
--  - Point
--  - Polyline

package.path = package.path .. ";../?.lua"
local ccgui = require("ccgui")

local TICKS_PER_SECOND = 20
local SECONDS_PER_TICK = 1 / TICKS_PER_SECOND

local function main()
	local screen = ccgui.Screen:new(term)
	local center = ccgui.Point:new(screen:width() / 2, screen:height() / 2)
	local poly   = ccgui.Polyline:new(center)

	local random_point = function()
		local x = math.random(1, screen:width())
		local y = math.random(1, screen:height())
		return ccgui.Point:new(x, y)
	end

	local random_color = function()
		return 2 ^ math.random(0, 14)
	end

	screen:attach(poly)
	while true do
		screen:draw()
		poly:add_point(random_point())
		local last_line = poly:line(poly:line_count())
		local color = random_color()
		last_line:set_fgcolor(color)
		last_line:set_bgcolor(color)
		poly:move_by(ccgui.Point:new(1, 0))
		os.sleep(SECONDS_PER_TICK)
	end
end

main()

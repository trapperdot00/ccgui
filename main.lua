local Screen = require("Screen")
local Point  = require("Point")

local Mark      = require("Widgets.Mark")
local Rectangle = require("Widgets.Rectangle")
local Function  = require("Widgets.Function")
local Line      = require("Widgets.Line")

local function main()
	local monitor = peripheral.find("monitor")
	if not monitor then
		printError("Monitor not found")
		print("Fallback to computer terminal.")
		os.sleep(1)
		monitor = term
	end

	local screen = Screen:new(monitor)
	local center_x = math.floor(screen:width() / 2)
	local center_y = math.floor(screen:height() / 2)

	local pos     = Point:new(center_x, center_y)
	local f       = function(x) return math.pow(x, 3) end
	local start_x = -center_x
	local end_x   = center_x
	local step    = 0.05
	local scale   = 0.005

	local func = Function:new(
		pos, f, start_x, end_x, step, scale
	)
	screen:attach(func)

	local x_line = Line:new(
		Point:new(1, center_y), Point:new(screen:width(), center_y)
	)
	screen:attach(x_line)

	local y_line = Line:new(
		Point:new(center_x, 1), Point:new(center_x, screen:height())
	)
	screen:attach(y_line)

	local z_line = Line:new(
		Point:new(1, screen:height()),
		Point:new(screen:width(), 1)
	)
	screen:attach(z_line)

	screen:draw()
	read()

	x_line:del()
	y_line:del()
	func:del()
	screen:del()
end

main()

local Screen = require("Screen")
local Point  = require("Point")

local Mark      = require("Mark")
local Rectangle = require("Rectangle")
local Function  = require("Function")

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

	local func = Function:new(
		Point:new(center_x, 2*center_y),
		function(x) return x*x end,
		-center_x, center_x,
		1,
		0.05
	)

	screen:attach(func)
	screen:draw()
	read()

	f:del()
	screen:del()
end

main()

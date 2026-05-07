local Screen = require("Screen")
local Point  = require("Point")

local Mark      = require("Mark")
local Rectangle = require("Rectangle")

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
	print(center_x, center_y)
	read()

	local rect = Rectangle:new(Point:new(1, 1), screen:width() - 2, screen:height() - 2)
	screen:attach(rect)

	screen:draw()
	read()

	rect:move_by(Point:new(1, 1))
	rect:set_width(rect:width() - 2)
	rect:set_height(rect:height() - 2)
	screen:draw()
	read()

	screen:del()
	rect:del()
end

main()

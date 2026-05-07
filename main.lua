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
	local mark   = Mark:new(Point:new(10, 10))
	local rect   = Rectangle:new(Point:new(20, 20), 20, 30)
	
	screen:attach(mark)
	screen:attach(rect)

	screen:draw()
	read()

	screen:del()
	mark:del()
end

main()

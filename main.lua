local Screen = require("Screen")
local Mark   = require("Mark")
local Point  = require("Point")

local function main()
--	local monitor = peripheral.find("monitor")
--	if not monitor then
--		printError("monitor not found")
--		return
--	end
	local screen = Screen:new(term)
	local mark   = Mark:new(Point:new(10, 10))
	
	screen:attach(mark)

	screen:draw()
	read()

	screen:del()
	mark:del()
end

main()

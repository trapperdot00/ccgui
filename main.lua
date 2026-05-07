local Screen = require("Screen")

local function main()
--	local monitor = peripheral.find("monitor")
--	if not monitor then
--		printError("monitor not found")
--		return
--	end
	local screen = Screen:new(term)
	local center_x = math.floor(screen:width() / 2)
	local center_y = math.floor(screen:height() / 2)

	local func = function(x) return x * x end
	local scale    = 0.05
	local offset_x = center_x
	local offset_y = 0

	print(screen:width(), 'x', screen:height())
	read()
	screen:plot(func, scale, offset_x, offset_y)
	read()
	screen:del()
end

main()

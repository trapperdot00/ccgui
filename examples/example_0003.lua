--
-- Plotting the x^3 function
--

package.path = package.path .. ";../?.lua"
local ccgui = require("ccgui")

local function main()
	local monitor = peripheral.find("monitor")
	if not monitor then
		printError("Monitor not found")
		print("Fallback to computer terminal.")
		os.sleep(1)
		monitor = term
	end

	local screen = ccgui.Screen:new(monitor)
	local center_x = math.floor(screen:width() / 2)
	local center_y = math.floor(screen:height() / 2)

	-- The x-axis
	local x_line = ccgui.Line:new(
		ccgui.Point:new(1, center_y),
		ccgui.Point:new(screen:width(), center_y)
	)
	x_line:set_fgcolor(colors.lightGray)
	screen:attach(x_line)

	-- The y-axis
	local y_line = ccgui.Line:new(
		ccgui.Point:new(center_x, 1),
		ccgui.Point:new(center_x, screen:height())
	)
	y_line:set_fgcolor(colors.lightGray)
	screen:attach(y_line)

	local pos     = ccgui.Point:new(center_x, center_y)
	local f       = function(x) return math.pow(x, 3) end
	local start_x = -center_x
	local end_x   = center_x
	local step    = 0.05
	local scale   = 0.005

	local func = ccgui.Function:new(
		pos, f, start_x, end_x, step, scale
	)
	func:set_fgcolor(colors.yellow)
	func:set_bgcolor(colors.gray)
	screen:attach(func)

	screen:draw()
	read() -- don't exit immediately

	-- clean up
	x_line:del()
	y_line:del()
	func:del()
	screen:del()
end

main()

--
-- Clickable 'Exit' button at the top-right
-- border of the screen.
--
-- Example usages of
--  - Point
--  - Screen
--  - LabeledButton (Widget)

package.path = package.path .. ";../?.lua"
local ccgui = require("ccgui")

-- Get monitor or fallback to terminal
local function get_monitor()
	local monitor = peripheral.find("monitor")
	if monitor == nil then
		return term
	end
	return monitor
end

local function main()
	local screen = ccgui.Screen:new(get_monitor())
	local should_exit = false

	local str    = "Exit"
	local pos    = ccgui.Point:new(screen:width() - str:len() - 1, 1)
	local width  = str:len() + 2
	local height = 1
	local work   = function() should_exit = true end
	local button = ccgui.LabeledButton:new(pos, width, height, work, str)
	button:set_fgcolor(colors.black)
	button:set_bgcolor(colors.white)

	screen:attach(button)
	while not should_exit do
		screen:draw()
		local event = { os.pullEvent() }
		if event[1] == "monitor_touch"
		or event[1] == "mouse_click" then
			local x = tonumber(event[3])
			local y = tonumber(event[4])
			local p = ccgui.Point:new(x, y)
			if button:intersects(p) then
				button:click()
				break
			end
		end
	end
	button:del()
	screen:del()
end

main()

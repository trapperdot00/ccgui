local Screen = require("Screen")
local Point  = require("Point")
local Button = require("Widgets.Button")

local function get_monitor()
	local monitor = peripheral.find("monitor")
	if monitor == nil then
		return term
	end
	return monitor
end

local function main()
	local screen   = Screen:new(get_monitor())
	local center_x = math.floor(screen:width()  / 2)
	local center_y = math.floor(screen:height() / 2)
	local center   = Point:new(center_x, center_y)

	local should_exit = false
	local on_click = function() should_exit = true end
	local button   = Button:new(center, 3, 2, on_click)
	screen:attach(button)

	while not should_exit do
		screen:draw()
		local event = { os.pullEvent() }
		if event[1] == "monitor_touch" then
			local x = tonumber(event[3])
			local y = tonumber(event[4])
			if button:intersects(Point:new(x, y)) then
				button:click()
			end
		end
	end

	button:del()
	screen:del()
end

main()

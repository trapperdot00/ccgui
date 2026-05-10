local Point         = require("utils.Point")
local Screen        = require("utils.Screen")
local LabeledButton = require("Widgets.LabeledButton")

-- Finds the first monitor or falls back to the terminal
local function get_monitor()
	local monitor = peripheral.find("monitor")
	if monitor == nil then
		return term
	end
	return monitor
end

-- Execute click callback on pressed button
local function work(buttons)
	local event = { os.pullEvent() }
	if event[1] == "monitor_touch" then
		local x = tonumber(event[3])
		local y = tonumber(event[4])
		local p = Point:new(x, y)
		for _, button in ipairs(buttons) do
			if button:intersects(p) then
				button:click()
				break
			end
		end
	end
end

local function clean_up(buttons)
	for _, button in ipairs(buttons) do
		button:del()
	end
end

local function main()
	local screen   = Screen:new(get_monitor())
	local should_exit = false

	local label = "Exit"
	local button = LabeledButton:new(
		Point:new(screen:width() - label:len() - 2, 1),
		label:len() + 2,
		1,
		function() should_exit = true end,
		label
	)
	screen:attach(button)

	while not should_exit do
		screen:draw()
		work({ button })
	end

	clean_up({ button })
	screen:del()
end

main()

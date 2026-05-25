--
-- Clickable 'Exit' button at the top-right
-- border of the screen.
--
-- Example usages of
--  - Point
--  - Screen
--  - LabeledButton (Widget)

local Point         = require("utils.Point")
local Screen        = require("utils.Screen")
local LabeledButton = require("Widgets.LabeledButton")

local function get_monitor()
	local monitor = peripheral.find("monitor")
	if monitor == nil then
		-- Fallback to terminal
		return term
	end
	return monitor
end

-- Execute click callback on pressed button
local function work(buttons)
	local event = { os.pullEvent() }
	if event[1] == "monitor_touch"
	or event[1] == "mouse_click" then
		local x = tonumber(event[3])
		local y = tonumber(event[4])
		local p = Point:new(x, y)
		for _, button in ipairs(buttons) do
			-- Find button that was clicked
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

	local str = "Exit"
	local pos = Point:new(
		screen:width() - str:len() - 1, 1
	)
	local width = str:len() + 2
	local height = 1
	local callback = function()
		should_exit = true
	end

	local button = LabeledButton:new(
		pos, width, height,
		callback, str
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

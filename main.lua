local Screen = require("utils.Screen")
local Point  = require("utils.Point")
local Button = require("Widgets.Button")

local function get_monitor()
	local monitor = peripheral.find("monitor")
	if monitor == nil then
		return term
	end
	return monitor
end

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
	local center_x = math.floor(screen:width()  / 2)
	local center_y = math.floor(screen:height() / 2)
	local center   = Point:new(center_x, center_y)

	local should_exit = false
	local buttons = {}

	local exit_button_width    = 3
	local exit_button_height   = 2
	local exit_button_pos      = Point:new(screen:width() - exit_button_width + 1, 1)
	local exit_button_callback = function() should_exit = true end

	local exit_button = Button:new(
		exit_button_pos,
		exit_button_width, exit_button_height,
		exit_button_callback
	)

	local create_button_width    = 5
	local create_button_height   = 3
	local create_button_pos      = center
	local create_button_callback
	create_button_callback = function()
		local width  = math.random(1, math.floor(screen:width() / 2))
		local height = math.random(1, math.floor(screen:height() / 3))
		local x = math.random(1, screen:width()  - width  - 1)
		local y = math.random(1, screen:height() - height - 1)
		local p = Point:new(x, y)
		local b = Button:new(p, width, height, create_button_callback)
		screen:attach(b)
		table.insert(buttons, b)
	end

	local create_button = Button:new(
		create_button_pos,
		create_button_width, create_button_height,
		create_button_callback
	)

	screen:attach(exit_button)
	screen:attach(create_button)
	table.insert(buttons, exit_button)
	table.insert(buttons, create_button)

	while not should_exit do
		screen:draw()
		work(buttons)
	end

	clean_up(buttons)
	screen:del()
end

main()

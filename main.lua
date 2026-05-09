local Screen = require("utils.Screen")
local Point  = require("utils.Point")
local Button = require("Widgets.Button")
local Text   = require("Widgets.Text")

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

	local exit_text_str = "Exit"
	local exit_text_pos = Point:new(screen:width() - exit_text_str:len() + 1, 1)
	local exit_text = Text:new(exit_text_pos, exit_text_str)

	local exit_button_width    = exit_text_str:len()
	local exit_button_height   = 1
	local exit_button_pos      = exit_text_pos
	local exit_button_callback = function() should_exit = true end

	local exit_button = Button:new(
		exit_button_pos,
		exit_button_width, exit_button_height,
		exit_button_callback
	)

	screen:attach(exit_button)
	screen:attach(exit_text)

	while not should_exit do
		screen:draw()
		work({ exit_button })
	end

	clean_up({ exit_button })
	screen:del()
end

main()

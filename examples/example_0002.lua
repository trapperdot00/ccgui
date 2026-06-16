--
-- Line-wrapping and line-truncating textboxes.
--
-- Input from stdin or from file (arg[1])
--
-- Example usages of
--  - Screen
--  - Point
--  - Rectangle (Widget)
--  - Text (Widget)
--

package.path = package.path .. ";../?.lua"
local ccgui = require("ccgui")

local function clamp(x, min, max)
	if x < min then return min end
	if x > max then return max end
	return x
end

local function readlines()
	local result = {}
	while true do
		local str = read() or '\n'
		if str == "EOF" then break end
		table.insert(result, str)
	end
	return table.concat(result, '\n')
end

local function read_str()
	local str, source
	if arg[1] ~= nil then
		source = arg[1]
		local filepath = fs.combine(
			shell.dir(), source
		)
		str = io.open(filepath):read('a')
	else
		print("Reading from stdin... " ..
			"Enter 'EOF' to end.")
		str = readlines()
		source = "stdin"
	end
	return str, source
end

local function should_print_usage()
	return (#arg > 1) or
		(#arg == 1 and (
			arg[1] == "--help" or
			arg[1] == "--usage")
		)
end

local function print_usage()
	local usage = string.format(
		"%s [filename]", arg[0]
	)
	print("usage:", usage)
end

local function handle_key_event(ctx)
	local event = { os.pullEvent() }
	if event[1] == "char" then
		handle_key_event(ctx)
	elseif event[1] == "key_up"
	or event[1] == "mouse_up" then
		ctx.should_exit = true
	end
end

local function handle_events(ctx)
	local event = { os.pullEvent() }
	if event[1] == "key" then
		handle_key_event(ctx)
	elseif event[1] == "mouse_up" then
		ctx.should_exit = true
	end
end

local function main()
	if should_print_usage() then
		print_usage()
		return
	end

	local monitor = peripheral.find("monitor")
	if not monitor then
		-- Fallback to primary terminal
		monitor = term
	end
	local screen = ccgui.Screen:new(monitor)

	local half_screen_width = screen:width() / 2

	-- Both Rectangles are of the same sizes
	local rect_width = math.floor(screen:width() / 2 * 0.8)
	local rect_height = math.floor(screen:height() * 0.8)

	-- Both Text widgets are of the same sizes,
	-- the size to fit perfectly into the
	-- rectangles
	local text_width = rect_width - 2
	local text_height = rect_height - 2

	-- Rectangle top-left corner coordinates:
	-- X of centered rectangle inside the
	-- corresponding screen-half
	local left_rect_x = 1 + (half_screen_width - rect_width) / 2
	local right_rect_x = 1 + (3 * half_screen_width - rect_width) / 2
	-- Y is the same for both:
	-- Y of centered rectangle with given height
	local rect_y = 1 + (screen:height() - rect_height) / 2

	-- Rectangle construction
	local left_rect = ccgui.Rectangle:new(
		ccgui.Point:new(left_rect_x, rect_y),
		rect_width, rect_height
	)
	left_rect:set_bgcolor(colors.cyan)
	local right_rect = ccgui.Rectangle:new(
		ccgui.Point:new(right_rect_x, rect_y),
		rect_width, rect_height
	)
	right_rect:set_bgcolor(colors.purple)

	-- String inside of the Text widgets
	local str, source = read_str()

	-- Titles above rectangles as Text
	-- (both truncating lines by default)
	local left_text_title = ccgui.Text:new(
		ccgui.Point:new(left_rect_x, rect_y - 1),
		rect_width, 1,
		"Line-truncating (" .. source .. ")"
	)
	left_text_title:set_bgcolor(colors.cyan)
	local right_text_title = ccgui.Text:new(
		ccgui.Point:new(right_rect_x, rect_y - 1),
		rect_width, 1,
		"Line-wrapping (" .. source .. ")"
	)
	right_text_title:set_bgcolor(colors.purple)

	-- Text Widgets inside Rectangles
	-- (first truncates, second wraps lines)
	local left_text = ccgui.Text:new(
		ccgui.Point:new(left_rect_x + 1, rect_y + 1),
		text_width, text_height, str,
		ccgui.Text.trunc
	)
	left_text:set_fgcolor(colors.lightGray)
	local right_text = ccgui.Text:new(
		ccgui.Point:new(right_rect_x + 1, rect_y + 1),
		text_width, text_height, str,
		ccgui.Text.wrap
	)
	right_text:set_fgcolor(colors.lightGray)

	-- Associate Widgets with the Screen
	screen:attach(left_text_title)
	screen:attach(left_rect)
	screen:attach(left_text)
	screen:attach(right_text_title)
	screen:attach(right_rect)
	screen:attach(right_text)

	-- Display Widgets wait for exit event
	screen:draw()
	local ctx = { should_exit = false }
	while not ctx.should_exit do
		handle_events(ctx)
	end
	screen:del() -- clean up screen
end

main()

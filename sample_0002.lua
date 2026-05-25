--
-- Line-wrapping and line-truncating textboxes.
-- Input from stdin or from file
--

local Screen = require("utils.Screen")
local Point  = require("utils.Point")

local Rectangle = require("Widgets.Rectangle")
local Text      = require("Widgets.Text")

local function clamp(x, min, max)
	if x < min then return min end
	if x > max then return max end
	return x
end

local function str_multiply(s, n)
	local result = ""
	for i = 1, n do
		result = result .. s
	end
	return result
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

local function print_usage()
	local usage = string.format("%s [filename]", arg[0])
	print("usage:", usage)
end

local function main()
	if #arg == 1 and (arg[1] == "--help" or arg[1] == "--usage") or #arg > 1 then
		print_usage()
		return
	end

	local monitor = peripheral.find("monitor")
	if not monitor then
		monitor = term
	end
	local screen = Screen:new(monitor)

	local rect_width  = math.floor(screen:width() / 2 * 0.8)
	local rect_height = math.floor(screen:height() * 0.8)

	local left_rect_x = (screen:width() / 2 - rect_width) / 2 + 1
	local right_rect_x = (3 * screen:width() / 2 - rect_width) / 2 + 1
	local rect_y = (screen:height() - rect_height) / 2

	local left_rect = Rectangle:new(
		Point:new(left_rect_x, rect_y),
		rect_width, rect_height
	)
	screen:attach(left_rect)
	local right_rect = Rectangle:new(
		Point:new(right_rect_x, rect_y),
		rect_width, rect_height
	)
	screen:attach(right_rect)

	local str
	if arg[1] ~= nil then
		str = io.open(fs.combine(shell.dir(), arg[1])):read('a')
	else
		print("Reading from stdin... Input 'EOF' to end.")
		str = readlines()
	end

	local left_text_title = Text:new(
		Point:new(left_rect_x, rect_y - 1),
		rect_width, 1,
		"Line-truncating", Text.trunc
	)
	local left_text = Text:new(
		Point:new(left_rect_x + 1, rect_y + 1),
		rect_width - 2, rect_height - 2,
		str, Text.trunc
	)
	screen:attach(left_text_title)
	screen:attach(left_text)

	local right_text_title = Text:new(
		Point:new(right_rect_x, rect_y - 1),
		rect_width, 1,
		"Line-wrapping", Text.trunc
	)
	local right_text = Text:new(
		Point:new(right_rect_x + 1, rect_y + 1),
		rect_width - 2, rect_height - 2,
		str, Text.wrap
	)
	screen:attach(right_text_title)
	screen:attach(right_text)

	screen:draw()
	read()
	screen:del()
end

main()

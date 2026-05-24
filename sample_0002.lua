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

local function main()
	if #arg ~= 3 then
		local usage = string.format(
			"%s <width> <height> <str>", arg[0]
		)
		print("usage:", usage)
		return
	end

	local monitor = peripheral.find("monitor")
	if not monitor then
		monitor = term
	end

	local screen = Screen:new(monitor)

	local outer_width  = clamp(
		tonumber(arg[1]), 0, screen:width()
	)
	local outer_height = clamp(
		tonumber(arg[2]), 0, screen:height()
	)

	local outer_topleft = Point:new(
		1 + (screen:width() - outer_width) / 2,
		1 + (screen:height() - outer_height) / 2
	)

	local rect = Rectangle:new(
		outer_topleft, outer_width, outer_height
	)
	screen:attach(rect)

	local inner_topleft = Point:new(
		outer_topleft.x + 1, outer_topleft.y + 1
	)
	local inner_width  = outer_width - 2
	local inner_height = outer_height - 2
	local inner_area = inner_width * inner_height

	local str = arg[3]
	local filled_str = str_multiply(
		str, math.ceil(inner_area / str:len())
	)
	local text = Text:new(
		inner_topleft,
		inner_width, inner_height, filled_str
	)
	screen:attach(text)

	screen:draw()
	read()
end

main()

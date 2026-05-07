local Screen = require("Screen")
local Point  = require("Point")

local Mark      = require("Widgets.Mark")
local Rectangle = require("Widgets.Rectangle")
local Function  = require("Widgets.Function")
local Line      = require("Widgets.Line")
local Polyline  = require("Widgets.Polyline")

local function get_monitor()
	local monitor = peripheral.find("monitor")
	if not monitor then
		return term
	end
	return monitor
end

local function main()
	local monitor = get_monitor()
	local screen = Screen:new(monitor)

	local x_scale = 9/6
	rect = Rectangle:new(Point:new(5, 10), x_scale * 10, 10)

	screen:attach(rect)
	local dx = 1
	local dy = 1
	while true do
		screen:draw()
		if rect:pos().x + rect:width() > screen:width() then
			dx = -1
		end
		if rect:pos().x <= 1 then
			dx = 1
		end
		if rect:pos().y + rect:height() > screen:height() then
			dy = -1
		end
		if rect:pos().y <= 1 then
			dy = 1
		end
		rect:move_by(Point:new(dx, dy))
		os.sleep(0.05)
	end
	rect:del()
	screen:del()
end

main()

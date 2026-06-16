package.path = package.path .. ";../?.lua"
local ccgui = require("ccgui")

local function get_monitor()
	local monitor = peripheral.find("monitor")
	if not monitor then
		return term
	end
	return monitor
end

local bouncer = setmetatable({}, { __index = ccgui.Rectangle })
bouncer.__index = bouncer

function bouncer:new
(pos, width, height, screen_width, screen_height, x_speed, y_speed, x_scale)
	local data = ccgui.Rectangle.new(self, pos, width, height)
	data.screen_width  = screen_width
	data.screen_height = screen_height
	data.floatx = pos.x
	data.floaty = pos.y
	data.x_speed = x_speed
	data.y_speed = y_speed
	data.x_scale = x_scale
	return data
end

function bouncer:next_pos()
	if self.floatx + self:width() > self.screen_width then
		self.x_speed = -1 * math.abs(self.x_speed)
	end
	if self.floatx < 2 then
		self.x_speed = math.abs(self.x_speed)
	end
	if self.floaty + self:height() > self.screen_height then
		self.y_speed = -1 * math.abs(self.y_speed)
	end
	if self.floaty < 2 then
		self.y_speed = math.abs(self.y_speed)
	end
	self.floatx = self.floatx + self.x_scale * self.x_speed
	self.floaty = self.floaty + self.y_speed
	self:move_to(ccgui.Point:new(self.floatx, self.floaty))
end

local function main()
	local monitor = get_monitor()
	local screen = ccgui.Screen:new(monitor)

	local x_scale = 9/6
	local bouncers = {}
	for i = 1, math.random(1, 10) do
		local x = math.random(1, screen:width() - 1)
		local y = math.random(1, screen:height() - 1)
		local w = math.random(3, 10)
		local h = math.random(3, 10)
		local s = math.random(500, 2000) / 1000
		local b = bouncer:new(
			ccgui.Point:new(x, y), x_scale * w, h,
			screen:width(), screen:height(), s, s, x_scale
		)
		local col = 2 ^ math.random(0, 14)
		b:set_fgcolor(col)
		b:set_bgcolor(col)
		screen:attach(b)
		table.insert(bouncers, b)
	end
	while true do
		screen:draw()
		for _, b in ipairs(bouncers) do
			b:next_pos()
		end
		os.sleep(0.05)
	end

	for _, b in ipairs(bouncers) do
		b:del()
	end
	screen:del()
end

main()

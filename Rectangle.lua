local Widget = require("Widget")
local Point  = require("Point")
local Rectangle = setmetatable({}, { __index = Widget })
Rectangle.__index = Rectangle

-- ==== Interface ==== --
--
-- Rectangle:new(pos, width, height)
-- Rectangle:draw()
--
-- ... and members inherited from Widget
--
-- ======================

function Rectangle:new(pos, width, height)
	local data = Widget.new(self, pos)
	data.width  = width
	data.height = height
	return data
end

local function draw_top_edge(self)
	local y = self.pos.y
	for x = self.pos.x, self.pos.x + self.width do
		self:paint(Point:new(x, y), '-')
	end
end

local function draw_bottom_edge(self)
	local y = self.pos.y + self.height
	for x = self.pos.x, self.pos.x + self.width do
		self:paint(Point:new(x, y), '-')
	end
end

local function draw_left_edge(self)
	local x = self.pos.x
	for y = self.pos.y, self.pos.y + self.height do
		self:paint(Point:new(x, y), '|')
	end
end

local function draw_right_edge(self)
	local x = self.pos.x + self.width
	for y = self.pos.y, self.pos.y + self.height do
		self:paint(Point:new(x, y), '|')
	end
end

function Rectangle:draw()
	draw_top_edge(self)
	draw_right_edge(self)
	draw_bottom_edge(self)
	draw_left_edge(self)
end

return Rectangle

local Widget = require("Widget")
local Point  = require("Point")
local Rectangle = setmetatable({}, { __index = Widget })
Rectangle.__index = Rectangle

-- ==== Interface ==== --
--
-- Rectangle:new(pos, width, height)
--
-- Rectangle:width()
-- Rectangle:set_width(width)
--
-- Rectangle:height()
-- Rectangle:set_height(height)
--
-- Rectangle:draw()
--
-- ... and members inherited from Widget
--
-- ======================

function Rectangle:new(pos, width, height)
	local data = Widget.new(self, pos)
	data.width_  = width
	data.height_ = height
	return data
end

function Rectangle:width()
	return self.width_
end

function Rectangle:set_width(width)
	self.width_ = width
end

function Rectangle:height()
	return self.height_
end

function Rectangle:set_height(height)
	self.height_ = height
end

local function draw_top_edge(self)
	local y = self:pos().y
	for x = self:pos().x, self:pos().x + self:width() do
		self:paint(Point:new(x, y), '-')
	end
end

local function draw_bottom_edge(self)
	local y = self:pos().y + self:height()
	for x = self:pos().x, self:pos().x + self:width() do
		self:paint(Point:new(x, y), '-')
	end
end

local function draw_left_edge(self)
	local x = self:pos().x
	for y = self:pos().y, self:pos().y + self:height() do
		self:paint(Point:new(x, y), '|')
	end
end

local function draw_right_edge(self)
	local x = self:pos().x + self:width()
	for y = self:pos().y, self:pos().y + self:height() do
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

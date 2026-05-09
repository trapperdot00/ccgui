local Widget = require("Widgets.Widget")
local Point  = require("utils.Point")
local Rectangle = setmetatable({}, { __index = Widget })
Rectangle.__index = Rectangle

-- ==== Interface ==== --
--
-- Rectangle:new(pos, width, height)
--
-- Rectangle:width()
-- Rectangle:height()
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

function Rectangle:height()
	return self.height_
end

local function draw_top_edge(self)
	local y = self:pos().y
	for x = self:pos().x + 1, self:pos().x + self:width() - 1 do
		self:paint(Point:new(x, y), '-')
	end
end

local function draw_bottom_edge(self)
	local y = self:pos().y + self:height()
	for x = self:pos().x + 1, self:pos().x + self:width() - 1 do
		self:paint(Point:new(x, y), '-')
	end
end

local function draw_left_edge(self)
	local x = self:pos().x
	for y = self:pos().y + 1, self:pos().y + self:height() - 1 do
		self:paint(Point:new(x, y), '|')
	end
end

local function draw_right_edge(self)
	local x = self:pos().x + self:width()
	for y = self:pos().y + 1, self:pos().y + self:height() - 1 do
		self:paint(Point:new(x, y), '|')
	end
end

local function draw_edges(self)
	draw_top_edge(self)
	draw_right_edge(self)
	draw_bottom_edge(self)
	draw_left_edge(self)
end

local function draw_corners(self)
	self:paint(self:pos(), '+')
	self:paint(Point:new(self:pos().x + self:width(), self:pos().y), '+')
	self:paint(Point:new(self:pos().x + self:width(), self:pos().y + self:height()), '+')
	self:paint(Point:new(self:pos().x, self:pos().y + self:height()), '+')
end

function Rectangle:draw()
	draw_edges(self);
	draw_corners(self)
end

return Rectangle

local Widget = require("Widget")
local Point  = require("Point")
local Rectangle = setmetatable({}, { __index = Widget })
Rectangle.__index = Rectangle

function Rectangle:new(pos, width, height)
	local data = Widget.new(self, pos)
	data.width  = width
	data.height = height
	return data
end

function Rectangle:draw_top_edge()
	local y = self.pos.y
	for x = self.pos.x, self.pos.x + self.width do
		self:paint(Point:new(x, y), '-')
	end
end

function Rectangle:draw_bottom_edge()
	local y = self.pos.y + self.height
	for x = self.pos.x, self.pos.x + self.width do
		self:paint(Point:new(x, y), '-')
	end
end

function Rectangle:draw_left_edge()
	local x = self.pos.x
	for y = self.pos.y, self.pos.y + self.height do
		self:paint(Point:new(x, y), '|')
	end
end

function Rectangle:draw_right_edge()
	local x = self.pos.x + self.width
	for y = self.pos.y, self.pos.y + self.height do
		self:paint(Point:new(x, y), '|')
	end
end

function Rectangle:draw()
	self:draw_top_edge()
	self:draw_right_edge()
	self:draw_bottom_edge()
	self:draw_left_edge()
end

return Rectangle

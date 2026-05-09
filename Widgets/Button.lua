local Widget    = require("Widgets.Widget")
local Point     = require("utils.Point")
local Rectangle = require("Widgets.Rectangle")
local Button    = setmetatable({}, { __index = Widget })
Button.__index  = Button

-- ==== Interface ==== --
--
-- Button:new(pos, width, height, callback)
--
-- Button:width()
-- Button:height()
--
-- Button:intersects(pos)
-- Button:click()
-- Button:draw()
--
-- ... and members inherited from Widget
--
-- ======================

-- Callback: function that takes no parameters,
--           called on button click
function Button:new(pos, width, height, callback)
	local data     = Widget.new(self, pos)
	data.width_    = width
	data.height_   = height
	data.callback_ = callback
	return data
end

function Button:width()
	return self.width_
end

function Button:height()
	return self.height_
end

function Button:intersects(pos)
	local ax = self:pos().x
	local bx = ax + self:width() - 1
	local ay = self:pos().y
	local by = ay + self:height() - 1
	local x_intersects = ax <= pos.x and pos.x <= bx
	local y_intersects = ay <= pos.y and pos.y <= by
	return x_intersects and y_intersects
end

function Button:click()
	self.callback_()
end

function Button:draw()
	for y = self:pos().y, self:pos().y + self:height() - 1 do
		for x = self:pos().x, self:pos().x + self:width() - 1 do
			local p = Point:new(x, y)
			self:paint(p, 'b')
		end
	end
end

return Button

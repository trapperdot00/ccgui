--
-- A Line is a kind of Widget that represents the segment
-- between two coordinates.
--
-- Uses Bresenham's line algorithm to calculate the line's pixels on the Screen.
--
-- ==== Interface ==== --
--
-- Line:new(p1, p2) : Constructs a new Line from two Points
--
-- Line:pos()       : Returns the start coordinate as an instance of Point
-- Line:pos2()      : Returns the end coordinate as an instance of Point
--
-- Line:draw()      : Draws the Line on the associated Screen
--
-- ... and members inherited from Widget
--
-- ======================

local Widget = require("ccgui.Widgets.Widget")
local Point  = require("ccgui.Point")

local Line   = setmetatable({}, { __index = Widget })
Line.__index = Line

function Line:new(p1, p2)
	local data = Widget.new(self, p1)
	data.pos2_ = p2
	return data
end

function Line:pos2()
	return self.pos2_
end

function Line:move_to(absolute_pos)
	local offset = absolute_pos - self.pos_
	self.pos_  = absolute_pos
	self.pos2_ = self.pos2_ + offset
end

function Line:move_by(relative_pos)
	self.pos_  = self.pos_  + relative_pos
	self.pos2_ = self.pos2_ + relative_pos
end

function Line:draw()
    local x0 = self:pos().x
    local y0 = self:pos().y
    local x1 = self:pos2().x
    local y1 = self:pos2().y

    local dx = math.abs(x1 - x0)
    local dy = -math.abs(y1 - y0)
    local sx = x0 < x1 and 1 or -1
    local sy = y0 < y1 and 1 or -1
    local err = dx + dy

    while true do
        self:paint(Point:new(x0, y0), '.')
        if x0 == x1 and y0 == y1 then
            break
        end
        local e2 = 2 * err
        if e2 >= dy then
            err = err + dy
            x0  = x0 + sx
        end
        if e2 <= dx then
            err = err + dx
            y0  = y0 + sy
        end
    end
end

return Line

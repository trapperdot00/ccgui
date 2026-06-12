--
-- A Function is a Widget that represents a plotted single-argumented function.
--
-- The given function is plotted from the specified starting x-value,
-- up until the ending x-value in increments of the given step.
--
-- The function's returned y-values are multiplied by the specified scaling,
-- which are then drawn on the Screen.
--
-- ==== Interface ==== --
--
-- Function:new(pos, func, from_x, to_x, step, scale) : Constructs a new Function
-- Function:draw()                                    : Draws itself on the Screen
--
-- ... and members inherited from Widget
--
-- ======================

local Widget   = require("ccgui.Widgets.Widget")
local Point    = require("ccgui.Point")

local Function = setmetatable({}, { __index = Widget })
Function.__index = Function

function Function:new(pos, func, from_x, to_x, step, scale)
	local data = Widget.new(self, pos)
	data.func_   = func
	data.from_x_ = from_x
	data.to_x_   = to_x
	data.step_   = step
	data.scale_  = scale
	return data
end

function Function:draw()
	for x = self.from_x_, self.to_x_, self.step_ do
		local y = -1 * self.func_(x) * self.scale_
		local abs_x = self:pos().x + x
		local abs_y = self:pos().y + y
		self:paint(Point:new(abs_x, abs_y), 'x')
	end
end

return Function

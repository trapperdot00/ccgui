local Widget   = require("Widgets.Widget")
local Point    = require("utils.Point")
local Function = setmetatable({}, { __index = Widget })
Function.__index = Function

-- ==== Interface ==== --
--
-- Function:new(pos, from_x, to_x, step, scale)
-- Function:draw()
--
-- ... and members inherited from Widget
--
-- ======================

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

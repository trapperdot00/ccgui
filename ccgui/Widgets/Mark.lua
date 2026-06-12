--
-- A Mark is a Widget that represents a specific coordinate on the Screen.
--
-- ==== Interface ==== --
--
-- Mark:new(pos) : Constructs a new Mark at the given Point
-- Mark:draw()   : Draws itself on the associated Screen
--
-- ... and members inherited from Widget
--
-- ======================

local Widget = require("ccgui.Widgets.Widget")

local Mark = setmetatable({}, { __index = Widget })
Mark.__index = Mark

function Mark:new(pos)
	return Widget.new(self, pos)
end

function Mark:draw()
	self:paint(self:pos(), 'x')
end

return Mark

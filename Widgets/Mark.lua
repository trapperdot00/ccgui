local Widget = require("Widgets.Widget")
local Mark = setmetatable({}, { __index = Widget })
Mark.__index = Mark

-- ==== Interface ==== --
--
-- Mark:new(pos)
-- Mark:draw()
--
-- ... and members inherited from Widget
--
-- ======================

function Mark:new(pos)
	return Widget.new(self, pos)
end

function Mark:draw()
	self:paint(self.pos(), 'x')
end

return Mark

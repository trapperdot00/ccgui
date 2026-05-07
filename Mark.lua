local Widget = require("Widget")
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
	local data = Widget.new(self)
	data.x = pos.x
	data.y = pos.y
	return data
end

function Mark:draw()
	self.screen.monitor.setCursorPos(self.x, self.y)
	self.screen.monitor.write('x')
end

return Mark

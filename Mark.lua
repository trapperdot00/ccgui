local Widget = require("Widget")
local Mark = setmetatable({}, {__index = Widget})
Mark.__index = Mark

function Mark:new(x, y)
	local data = Widget.new(self)
	data.x = x
	data.y = y
	return data
end

function Mark:draw()
	self.screen.monitor.setCursorPos(self.x, self.y)
	self.screen.monitor.write('x')
end

return Mark

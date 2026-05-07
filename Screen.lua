local Screen = {}
Screen.__index = Screen

-- ==== Interface ==== --
--
-- Screen:new(monitor)
-- Screen:del()
--
-- Screen:width()
-- Screen:height()
--
-- Screen:clear()
-- Screen:draw(x, y, char)
-- Screen:plot(func, scale, offset_x, offset_y)
--
-- ======================

function Screen:new(monitor)
	return setmetatable({
		monitor = monitor,
	}, Screen)
end

function Screen:del()
	self:clear()
	self.monitor.setCursorPos(1, 1)
end

function Screen:width()
	return ({self.monitor.getSize()})[1]
end

function Screen:height()
	return ({self.monitor.getSize()})[2]
end

function Screen:clear()
	self.monitor.clear()
end

function Screen:draw(x, y, char)
	self.monitor.setCursorPos(x, y)
	self.monitor.blit(char, "0", "F")
end

function Screen:plot(func, scale, offset_x, offset_y)
	local invert_y = function(y)
		return self:height() - y + 1
	end
	for x = 1, self:width() do
		local y = invert_y(func(x - offset_x) * scale + offset_y)
		self:draw(x, y, 'x')
	end
end

return Screen

local Widget = {}
Widget.__index = Widget

-- ==== Interface ==== --
--
-- Widget:new(pos)
-- Widget:del()
--
-- Widget:attach(screen)
-- Widget:detach(screen)
--
-- Widget:paint(pos, char)
-- Widget:draw()
--
-- ======================

function Widget:new(pos)
	return setmetatable({
		pos    = pos,
		screen = nil,
	}, self)
end

function Widget:del()
	if self.screen then
		self.screen:detach(self)
	end
end

function Widget:attach(screen)
	if self.screen ~= nil then
		error("Widget:attach(screen) called for Widget with nonempty screen", 0)
	end
	self.screen = screen
end

function Widget:detach(screen)
	if self.screen == nil then
		error("Widget:detach(screen) called for Widget with empty screen", 0)
	end
	if self.screen ~= screen then
		error("Widget:detach(screen): screen mismatch", 0)
	end
	self.screen = nil
end

function Widget:paint(pos, char)
	self.screen.monitor.setCursorPos(pos.x, pos.y)
	self.screen.monitor.write(char)
end

function Widget:draw()
	error("Widget:draw() must be implemented in derived classes.", 0)
end

return Widget

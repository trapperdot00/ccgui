local Widget = {}
Widget.__index = Widget

-- ==== Interface ==== --
--
-- Widget:new(pos)
-- Widget:del()
--
-- Widget:get_pos()
-- Widget:move_to(absolute_pos)
-- Widget:move_by(relative_pos)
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

function Widget:get_pos()
	return self.pos
end

function Widget:move_to(absolute_pos)
	self.pos = absolute_pos
end

function Widget:move_by(relative_pos)
	self.pos.x = self.pos.x + relative_pos.x
	self.pos.y = self.pos.y + relative_pos.y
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

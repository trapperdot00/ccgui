local Widget = {}
Widget.__index = Widget

-- ==== Interface ==== --
--
-- Widget:new(pos)
-- Widget:del()
--
-- Widget:pos()
-- Widget:move_to(absolute_pos)
-- Widget:move_by(relative_pos)
--
-- Widget:screen()
-- Widget:attach(screen)
-- Widget:detach(screen)
--
-- Widget:paint(pos, char)
-- Widget:draw()
--
-- ======================

function Widget:new(pos)
	return setmetatable({
		pos_    = pos,
		screen_ = nil,
	}, self)
end

function Widget:del()
	if self:screen() then
		self:screen():detach(self)
	end
end

function Widget:pos()
	return self.pos_
end

function Widget:move_to(absolute_pos)
	self.pos_ = absolute_pos
end

function Widget:move_by(relative_pos)
	self.pos_.x = self.pos_.x + relative_pos.x
	self.pos_.y = self.pos_.y + relative_pos.y
end

function Widget:screen()
	return self.screen_
end

function Widget:attach(screen)
	if self:screen() ~= nil then
		error("Widget:attach(screen) called for Widget with screen", 0)
	end
	self.screen_ = screen
end

function Widget:detach(screen)
	if self:screen() == nil then
		error("Widget:detach(screen) called for Widget with no screen", 0)
	end
	if self:screen() ~= screen then
		error("Widget:detach(screen): screen mismatch", 0)
	end
	self.screen_ = nil
end

function Widget:paint(pos, char)
	self:screen():monitor().setCursorPos(pos.x, pos.y)
	self:screen():monitor().write(char)
end

function Widget:draw()
	error("Widget:draw() must be implemented in derived classes.", 0)
end

return Widget

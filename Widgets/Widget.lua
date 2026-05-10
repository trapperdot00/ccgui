--
-- Widget describes the abstract interface of a graphical entity
-- that can be attached to and detached from a Screen.
--
-- A Widget instance keeps track of its associated Screen, if any.
--
-- A Screen can be associated by the 'attach' method and
-- disassociated by the 'detach' method, however the direct usage of these
-- methods should be avoided, as it only establishes a one-way connection
-- from a Widget to a Screen; use Screen's attach and detach methods instead!
--
-- Widgets can be moved after construction but not resized.
--
-- Each Widget subclass should contain the logic for displaying
-- itself on the Screen, which should be implemented in the 'draw' method,
-- taking no parameters; and it shouldn't be called directly.
-- The Screen calls each Widget's 'draw' method when it is necessary.
--
-- ==== Interface ==== --
--
-- Widget:new(pos)              : Constructs a new Widget at the given (top-left) Point
-- Widget:del()                 : Destructs the Widget
--
-- Widget:pos()                 : Returns the top-left coordinate of the Widget
--                                in an instance of the type Point
--
-- Widget:move_to(absolute_pos) : Moves the Widget to an absolute position
--                                defined by an instance of the type Point
-- Widget:move_by(relative_pos) : Moves the Widget by an offset
--                                defined by an instance of the type Point
--
-- Widget:screen()              : Returns the associated Screen, or nil if none
--
-- Widget:attach(screen)        : Establishes a one-way connection to a screen
--                                WARNING: Screen:attach(widget) should be used
-- Widget:detach(screen)        : Destroys the one-way connection to a screen
--                                WARNING: Screen:detach(widget) should be used
--
-- Widget:paint(pos, char)      : Draws the char(s) on the associated Screen at the given coordinate
--
-- Widget:draw()                : Displays itself on the associated Screen
--                                WARNING: Subclasses should implement this!
--
-- ======================

local Widget = {}
Widget.__index = Widget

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

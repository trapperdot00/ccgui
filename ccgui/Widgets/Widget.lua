--
-- Widget describes the abstract interface of a graphical entity
-- that can be attached to and detached from a Screen.
--
-- A Widget instance keeps track of its associated Screen, if any.
--
-- A Screen can be associated by 'Widget:attach(screen)' and
-- disassociated by 'Widget:detach(screen)', however the direct usage of these
-- methods should be avoided, as it only establishes a one-way connection
-- from a Widget to a Screen; use Screen's attach and detach methods instead!
--
-- Widgets can be moved after construction but not resized.
--
-- Each Widget subclass should contain the logic for displaying
-- itself on the Screen, implemented in the subclass' overridden 'draw()' method
-- taking no parameters.
-- The Screen calls 'Widget:draw()' for each Widget when it is necessary.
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
-- Widget:set_fgcolor(color)    : Set the Widget's foreground color
-- Widget:set_bgcolor(color)    : Set the Widget's background color
--
-- Widget:screen()              : Returns the associated Screen, or nil if none
--
-- Widget:attach(screen)        : Establishes a one-way connection to a screen
--                                WARNING: Screen:attach(widget) should be used
-- Widget:detach(screen)        : Destroys the one-way connection to a screen
--                                WARNING: Screen:detach(widget) should be used
--
-- Widget:paint(pos, char)      : Draws the character on the associated Screen
--                                at the given coordinate, using the associated colors
--
-- Widget:draw()                : Displays itself on the associated Screen
--                                WARNING: Subclasses should implement this!
--
-- ======================

local Widget    = {}
Widget.__index  = Widget

function Widget:new(pos)
	return setmetatable({
		pos_     = pos,
		screen_  = nil,
		fgcolor_ = colors.white,
		bgcolor_ = colors.black,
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
	self.pos_ = self.pos_ + relative_pos
end

function Widget:set_fgcolor(color)
	self.fgcolor_ = color
end

function Widget:set_bgcolor(color)
	self.bgcolor_ = color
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
	self:screen():paint(pos, char, self.fgcolor_, self.bgcolor_)
end

function Widget:draw()
	error("Widget:draw() must be implemented in derived classes.", 0)
end

return Widget

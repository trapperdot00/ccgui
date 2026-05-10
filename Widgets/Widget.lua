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

local ccexpect  = require("cc.expect")
local expect    = ccexpect.expect
local field     = ccexpect.field
local contracts = require("utils.contracts")
local Widget    = {}
Widget.__index  = Widget

function Widget:new(pos, ...)
	expect(1, pos, "table")
	field(pos, "x", "number")
	field(pos, "y", "number")
	contracts.no_trailing(...)
	return setmetatable({
		pos_    = pos,
		screen_ = nil,
	}, self)
end

function Widget:del(...)
	contracts.no_trailing(...)
	if self:screen() then
		self:screen():detach(self)
	end
end

function Widget:pos(...)
	contracts.no_trailing(...)
	return self.pos_
end

function Widget:move_to(absolute_pos, ...)
	expect(1, absolute_pos, "table")
	field(absolute_pos, "x", "number")
	field(absolute_pos, "y", "number")
	contracts.no_trailing(...)
	self.pos_ = absolute_pos
end

function Widget:move_by(relative_pos, ...)
	expect(1, relative_pos, "table")
	field(relative_pos, "x", "number")
	field(relative_pos, "y", "number")
	contracts.no_trailing(...)
	self.pos_.x = self.pos_.x + relative_pos.x
	self.pos_.y = self.pos_.y + relative_pos.y
end

function Widget:screen(...)
	contracts.no_trailing(...)
	return self.screen_
end

function Widget:attach(screen, ...)
	expect(1, screen, "table")
	field(screen, "attach", "function")
	field(screen, "detach", "function")
	field(screen, "monitor", "function")
	contracts.no_trailing(...)
	if self:screen() ~= nil then
		error("Widget:attach(screen) called for Widget with screen", 0)
	end
	self.screen_ = screen
end

function Widget:detach(screen, ...)
	-- No validation check for screen, as
	-- tables can only be equal if they reference the same table
	contracts.no_trailing(...)
	if self:screen() == nil then
		error("Widget:detach(screen) called for Widget with no screen", 0)
	end
	if self:screen() ~= screen then
		error("Widget:detach(screen): screen mismatch", 0)
	end
	self.screen_ = nil
end

function Widget:paint(pos, char, ...)
	expect(1, pos, "table")
	field(pos, "x", "number")
	field(pos, "y", "number")
	expect(2, char, "string")
	contracts.no_trailing(...)
	self:screen():monitor().setCursorPos(pos.x, pos.y)
	self:screen():monitor().write(char)
end

function Widget:draw(...)
	contracts.no_trailing(...)
	error("Widget:draw() must be implemented in derived classes.", 0)
end

return Widget

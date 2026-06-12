--
-- A Polyline is a Widget that represents one or more segment-connected coordinates.
--
-- A Polyline containing a single Point cannot be represented.
-- Newly added Points are connected to the previously added Point with a Line.
--
-- ==== Interface ==== --
--
-- Polyline:new(p)         : Constructs a Polyline with the given Point as its first coordinate
-- Polyline:line_count()   : Returns the amount of lines stored
-- Polyline:line(n)        : Returns the nth line
-- Polyline:add_point(p)   : Adds a new Point
--
-- Polyline:draw()
--
-- ... and members inherited from CompositeWidget
--
-- ======================

local CompositeWidget = require("ccgui.Widgets.CompositeWidget")
local Line = require("ccgui.Widgets.Line")

local Polyline   = setmetatable({}, { __index = CompositeWidget })
Polyline.__index = Polyline

function Polyline:line_count()
	return #self.children_
end

function Polyline:line(n)
	return self.children_[n]
end

function Polyline:add_point(p)
	local line
	if #self.children_ == 0 then
		line = Line:new(self:pos(), p)
	else
		line = Line:new(self.children_[#self.children_]:pos2(), p)
	end
	line:set_fgcolor(self.fgcolor_)
	line:set_bgcolor(self.bgcolor_)
	line.screen_ = self:screen()
	table.insert(self.children_, line)
end

return Polyline

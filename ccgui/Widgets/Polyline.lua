--
-- A Polyline is a Widget that represents one or more segment-connected coordinates.
--
-- A Polyline containing a single Point cannot be represented.
-- Newly added Points are connected to the previously added Point with a Line.
--
-- ==== Interface ==== --
--
-- Polyline:new(p)         : Constructs a Polyline with the given Point as its first coordinate
-- Polyline:line_count()   : Returns the count of lines
-- Polyline:line(n)        : Returns the nth line
-- Polyline:add_point(p)   : Adds a new Point
--
-- Polyline:draw()
--
-- ... and members inherited from Widget
--
-- ======================

local Widget = require("ccgui.Widgets.Widget")
local Line   = require("ccgui.Widgets.Line")

local Polyline   = setmetatable({}, { __index = Widget })
Polyline.__index = Polyline

function Polyline:new(p)
	local data = Widget.new(self, p)
	data.lines_ = {}
	return data
end

function Polyline:line_count()
	return #self.lines_
end

function Polyline:line(n)
	return self.lines_[n]
end

function Polyline:add_point(p)
	local line
	if #self.lines_ == 0 then
		line = Line:new(self:pos(), p)
	else
		line = Line:new(self.lines_[#self.lines_]:pos2(), p)
	end
	line.screen_ = self:screen()
	table.insert(self.lines_, line)
end

function Polyline:set_fgcolor(color)
	Widget.set_fgcolor(self, color)
	for _, line in ipairs(self.lines_) do
		line:set_fgcolor(color)
	end
end

function Polyline:set_bgcolor(color)
	Widget.set_bgcolor(self, color)
	for _, line in ipairs(self.lines_) do
		line:set_bgcolor(color)
	end
end

function Polyline:attach(screen)
	Widget.attach(self, screen)
	for _, line in ipairs(self.lines_) do
		line:attach(screen)
	end
end

function Polyline:detach(screen)
	Widget.detach(self, screen)
	for _, line in ipairs(self.lines_) do
		line:detach(screen)
	end
end

function Polyline:draw()
	for _, line in ipairs(self.lines_) do
		line:draw()
	end
end

return Polyline

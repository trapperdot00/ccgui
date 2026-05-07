local Widget   = require("Widgets.Widget")
local Line     = require("Widgets.Line")
local Polyline = setmetatable({}, { __index = Widget })
Polyline.__index = Polyline

-- ==== Interface ==== --
--
-- Polyline:new(p)
-- Polyline:add_point(p)
--
-- Polyline:attach(screen)
-- Polyline:detach(screen)
--
-- Polyline:draw()
--
-- ... and members inherited from Widget
--
-- ======================

function Polyline:new(p)
	local data = Widget.new(self, p)
	data.lines_ = {}
	return data
end

function Polyline:add_point(p)
	local line
	if #self.lines_ == 0 then
		line = Line:new(self:pos(), p)
	else
		line = Line:new(self.lines_[#self.lines_]:pos2(), p)
	end
	table.insert(self.lines_, line)
end

function Polyline:attach(screen)
	for _, line in ipairs(self.lines_) do
		line:attach(screen)
	end
end

function Polyline:detach(screen)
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

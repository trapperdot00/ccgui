--
-- CompositeWidget serves as a base class for Widget groups.
--

local Widget = require("ccgui.Widgets.Widget")

local CompositeWidget = setmetatable({}, { __index = Widget })
CompositeWidget.__index = CompositeWidget

function CompositeWidget:new(pos)
	local this = Widget.new(self, pos)
	this.children_ = {}
	return this
end

function CompositeWidget:move_to(absolute_pos)
	Widget.move_to(self, absolute_pos)
	for _, child in ipairs(self.children_) do
		child:move_to(absolute_pos)
	end
end

function CompositeWidget:move_by(relative_pos)
	Widget.move_by(self, relative_pos)
	for _, child in ipairs(self.children_) do
		child:move_by(relative_pos)
	end
end

function CompositeWidget:set_fgcolor(color)
	Widget.set_fgcolor(self, color)
	for _, child in ipairs(self.children_) do
		child:set_fgcolor(color)
	end
end

function CompositeWidget:set_bgcolor(color)
	Widget.set_bgcolor(self, color)
	for _, child in ipairs(self.children_) do
		child:set_bgcolor(color)
	end
end

function CompositeWidget:attach(screen)
	Widget.attach(self, screen)
	for _, child in ipairs(self.children_) do
		child:attach(screen)
	end
end

function CompositeWidget:detach(screen)
	Widget.detach(self, screen)
	for _, child in ipairs(self.children_) do
		child:detach(screen)
	end
end

function CompositeWidget:draw()
	for _, child in ipairs(self.children_) do
		child:draw()
	end
end

return CompositeWidget

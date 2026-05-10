--
-- Text is a Widget that represents characters on the Screen.
--
-- The text does not wrap over the lines.
--
-- ==== Interface ==== --
--
-- Text:new(pos, text) : Constructs a Text instance
--
-- Text:get_text()     : Returns the held string
-- Text:draw()         : Draws itself on the Screen
--
-- ... and members inherited from Widget
--
-- =================== --

local Widget = require("Widgets.Widget")
local Point  = require("utils.Point")
local Text   = setmetatable({}, { __index = Widget })
Text.__index = Text

function Text:new(pos, text)
	local data = Widget.new(self, pos)
	data.text_ = text
	return data
end

function Text:get_text()
	return self.text_
end

function Text:draw()
	self:paint(self:pos(), self:get_text())
end

return Text

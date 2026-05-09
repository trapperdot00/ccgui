local Widget = require("Widgets.Widget")
local Point  = require("Point")
local Text   = setmetatable({}, { __index = Widget })
Text.__index = Text

-- ==== Interface ==== --
--
-- Text:new(pos, text)
--
-- Text:get_text()
-- Text:draw()
--
-- ... and members inherited from Widget
--
-- =================== --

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

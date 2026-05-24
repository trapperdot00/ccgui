--
-- Text is a Widget that represents characters on the Screen.
--
-- The text does not wrap over the lines.
--
-- ==== Interface ==== --
--
-- Text:new(pos, width, height, str) : Constructs a Text instance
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

function Text:new(pos, width, height, str)
	local data  = Widget.new(self, pos)
	data.text_  = str
	data.width  = width
	data.height = height
	return data
end

function Text:get_text()
	return self.text_
end

function Text:draw()
	local ax = self:pos().x
	local bx = self:pos().x + self.width - 1
	local ay = self:pos().y
	local by = self:pos().y + self.height - 1
	local x = ax
	local y = ay
	for i = 1, self:get_text():len() do
		if y > by then
			break
		end
		local c = self:get_text():sub(i, i)
		local p = Point:new(x, y)
		self:paint(p, c)
		if i % (bx - ax + 1) == 0 then
			y = y + 1
			x = self:pos().x
		else
			x = x + 1
		end
	end
end

return Text

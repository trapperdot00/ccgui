--
-- Text is a Widget that represents characters
-- on the Screen inside a rectangular area.
--
-- The text is line-wrapped.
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

local ccexpect  = require("cc.expect")
local expect    = ccexpect.expect
local range     = ccexpect.range
local contracts = require("utils.contracts")
local Widget    = require("Widgets.Widget")
local Point     = require("utils.Point")
local Text      = setmetatable({}, { __index = Widget })
Text.__index    = Text

function Text:new(pos, width, height, str, ...)
	local data  = Widget.new(self, pos)
	expect(2, width, "number")
	range(width, 0)
	expect(3, height, "number")
	range(height, 0)
	expect(4, str, "string")
	contracts.no_trailing(...)
	data.text_  = str
	data.width  = width
	data.height = height
	return data
end

function Text:get_text(...)
	contracts.no_trailing(...)
	return self.text_
end

function Text:draw(...)
	contracts.no_trailing(...)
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
		if c == '\n' then
			goto linebreak
		end
		self:paint(p, c)
		if i % (bx - ax + 1) == 0 then
			goto linebreak
		else
			x = x + 1
			goto next
		end
		::linebreak::
		y = y + 1
		x = self:pos().x
		::next::
	end
end

return Text

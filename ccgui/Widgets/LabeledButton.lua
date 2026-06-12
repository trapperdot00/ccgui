--
-- LabeledButton is a Button with a Text label.
--
-- Represents the specified text wrapped inside square brackets
-- (e.g. 'MyText' -> '[MyText]').
--
-- LabeledButtons with larger width than its' held Text's length
-- are right padded with spaces
-- (e.g. 'MyText' -> '[    MyText]' for 12 width LabeledButtons).
--
-- The user is responsible for passing a width of
-- at least the specified text's length plus two, for each square bracket.
--
-- See Button's docs for more info.
--
-- ==== Interface ==== --
--
-- LabeledButton:new(pos, width, height, callback, label) : Constructs a LabeledButton
--
-- LabeledButton:draw()                                   : Draws itself on the associated Screen
--
-- =================== --

local Button          = require("ccgui.Widgets.Button")
local Point           = require("ccgui.Point")
local Text            = require("ccgui.Widgets.Text")

local LabeledButton   = setmetatable({}, { __index = Button })
LabeledButton.__index = LabeledButton

function LabeledButton:new(pos, width, height, callback, label)
	if width < label:len() + 2 then
		error("LabeledButton:new(): label doesn't fit width", 0)
	end
	if height < 1 then
		error("LabeledButton:new(): height < 1", 0)
	end
	local data  = Button.new(self, pos, width, height, callback)
	data.text_  = Text:new(
		pos, width, height,
		string.format("[%"..tostring(width - 2).."s]", label)
	)
	return data
end

function LabeledButton:set_fgcolor(color)
	Button.set_fgcolor(self, color)
	self.text_:set_fgcolor(color)
end

function LabeledButton:set_bgcolor(color)
	Button.set_bgcolor(self, color)
	self.text_:set_bgcolor(color)
end

function LabeledButton:attach(screen)
	Button.attach(self, screen)
	self.text_:attach(screen)
end

function LabeledButton:detach(screen)
	Button.detach(self, screen)
	self.text_:detach(screen)
end

function LabeledButton:draw()
	self.text_:draw()
end

return LabeledButton

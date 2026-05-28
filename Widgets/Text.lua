--
-- Text is a Widget that represents characters
-- on the Screen inside a rectangular area.
--
-- The text is either line-wrapped or truncated.
--
-- ==== Interface ==== --
--
-- Text:new(pos, width, height, str, mode = Text.trunc)
--
-- Text:width()        : Get width
-- Text:height()       : Get height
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

local Text      = setmetatable({
	wrap  = 1,
	trunc = 2
}, { __index = Widget })
Text.__index    = Text

function Text:new(pos, width, height, str, mode, ...)
	local data  = Widget.new(self, pos)

	-- Type-safety bloat
	expect(2, width, "number")
	range(width, 0)
	expect(3, height, "number")
	range(height, 0)
	expect(4, str, "string")
	expect(5, mode, "number", "nil")
	if mode == nil then mode = Text.trunc end
	range(mode, 1, 2)
	contracts.no_trailing(...)

	data.text_   = str
	data.width_  = width
	data.height_ = height
	data.mode    = mode
	return data
end

function Text:width()
	return self.width_
end

function Text:height()
	return self.height_
end

function Text:get_text(...)
	contracts.no_trailing(...)
	return self.text_
end

local function split(str, ch)
	assert(ch:len() == 1)
	local result = {}
	local begin = 1
	for finish = 1, str:len() do
		if str:sub(finish, finish) == ch then
			if begin == finish then
				table.insert(result, "")
			else
				local part = str:sub(begin, finish)
				table.insert(result, part)
			end
			begin = finish + 1
		end
	end
	if #result == 0 then
		table.insert(result, str)
	elseif begin <= str:len() then
		table.insert(result, str:sub(begin))
	end
	return result
end

local function splitlines(text)
	return split(text:get_text(), '\n')
end

local function truncate(text, line)
	return line:sub(1, text.width_)
end

local function truncate_lines(text, lines)
	local result = {}
	for _, line in ipairs(lines) do
		table.insert(result, truncate(text, line))
	end
	return result
end

local function wrap(text, line)
	local result = {}
	local i = 1
	while i <= line:len() do
		table.insert(result, line:sub(i, i + text.width_ - 1))
		i = i + text.width_
	end
	if #result == 0 then
		table.insert(result, "")
	end
	return result
end

local function wrap_lines(text, lines)
	local result = {}
	for _, line in ipairs(lines) do
		for _, wline in ipairs(wrap(text, line)) do
			table.insert(result, wline)
		end
	end
	return result
end

local function map_lines(text, lines)
	local result = {}
	for i = 1, math.min(text.height_, #lines) do
		local p = Point:new(
			text:pos().x,
			text:pos().y + i - 1
		)
		table.insert(result,
			{ pos = p, str = lines[i] }
		)
	end
	return result
end

local function get_lines(text)
	local result = {}
	local rawlines = splitlines(text)

	local lines
	if text.mode == Text.trunc then
		lines = truncate_lines(text, rawlines)
	elseif text.mode == Text.wrap then
		lines = wrap_lines(text, rawlines)
	end

	if lines == nil then
		error("invalid Text line-mode")
	end

	return map_lines(text, lines)
end

function Text:draw(...)
	contracts.no_trailing(...)
	for _, line in ipairs(get_lines(self)) do
		self:paint(line.pos, line.str)
	end
end

return Text

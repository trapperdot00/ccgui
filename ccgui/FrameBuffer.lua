--
-- ==== Interface ==== --
--
-- FrameBuffer:new(width, height)
-- FrameBuffer:clear()
-- FrameBuffer:width()
-- FrameBuffer:height()
-- FrameBuffer:paint(pos, char, fgcolor, bgcolor)
-- FrameBuffer:draw(monitor)
--
-- =================== --

local FrameBuffer = {}
FrameBuffer.__index = FrameBuffer

local function empty_fb(width, height)
	local fb = {}
	for i = 1, width * height do
		table.insert(fb, {})
	end
	return fb
end

function FrameBuffer:new(width, height)
	local this = setmetatable({
		width_  = width,
		height_ = height,
		data_   = nil,
	}, FrameBuffer)
	this:clear()
	return this
end

function FrameBuffer:clear()
	self.data_ = empty_fb(self.width_, self.height_)
end

function FrameBuffer:width()
	return self.width_
end

function FrameBuffer:height()
	return self.height_
end

local function pos_to_index(fb, pos)
	return (pos.y - 1) * fb:width() + pos.x
end

local function pos_out_of_range(fb, pos)
	return pos.x < 1 or pos.x > fb:width()
		or pos.y < 1 or pos.y > fb:height()
end

function FrameBuffer:paint(pos, char, fgcolor, bgcolor)
	if pos_out_of_range(self, pos) then return end
	local i = pos_to_index(self, pos)
	self.data_[i] = {
		char = char,
		fgcolor = fgcolor,
		bgcolor = bgcolor,
	}
end

function FrameBuffer:draw(monitor)
	monitor.clear()
	for i, cell in pairs(self.data_) do
		if cell.char and cell.fgcolor and cell.bgcolor then
			local x = (i - 1) % self:width() + 1
			local y = (i - 1) / self:width() + 1
			monitor.setCursorPos(x, y)
			monitor.blit(
				cell.char,
				colors.toBlit(cell.fgcolor),
				colors.toBlit(cell.bgcolor)
			)
		end
	end
end

return FrameBuffer

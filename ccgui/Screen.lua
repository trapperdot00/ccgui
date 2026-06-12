--
-- Screen encapsulates a physical monitor/terminal peripheral
-- and allows Widget subclasses to be placed on it to be
-- later drawn on the screen.
--
-- Widgets can be associated by 'Screen:attach(widget)' and
-- disassociated by 'Screen:detach(widget)'.
-- The associations are duplex: the Screen knows its Widgets,
-- and each Widgets knows its Screen that it can draw on.
--
-- WARNING:
-- The (de)associations should be performed using Screen's methods
-- to ensure the two-way connection is properly established!
--
-- When the desired Widgets have been attached, it is time to draw them
-- using 'Screen:draw()' - a method that calls 'Widget:draw()' for each attached Widget.
-- 'Screen:draw()' first clears the screen, then starts drawing each Widget.
--
-- ==== Interface ==== --
--
-- Screen:new(monitor)   : Constructs a new Screen from a wrapped peripheral
-- 						   (e.g. from calling peripheral.find('monitor')
-- Screen:del()          : Destructs the Screen
--
-- Screen:monitor()      : Returns the associated terminal/monitor peripheral
--
-- Screen:width()        : Returns the associated terminal/monitor's physical width
-- Screen:height()       : Returns the associated terminal/monitor's physical height
--
-- Screen:attach(widget) : Associates the given widget with the screen
-- Screen:detach(widget) : Deassociates the given widget with the screen
--
-- Screen:draw()         : Draws each widget
--
-- ======================

local FrameBuffer = require("ccgui.FrameBuffer")

local Screen   = {}
Screen.__index = Screen

function Screen:new(monitor)
	return setmetatable({
		monitor_     = monitor,
		widgets_     = {},
		framebuffer_ = FrameBuffer:new(monitor.getSize()),
	}, self)
end

function Screen:del()
	for _, widget in ipairs(self.widgets_) do
		widget:detach(self)
	end
	self:monitor().setCursorPos(1, 1)
	self:monitor().clear()
end

function Screen:monitor()
	return self.monitor_
end

function Screen:width()
	return ({self:monitor().getSize()})[1]
end

function Screen:height()
	return ({self:monitor().getSize()})[2]
end

function Screen:attach(widget)
	widget:attach(self)
	table.insert(self.widgets_, widget)
end

function Screen:detach(widget)
	widget:detach(self)
	for i = 1, #self.widgets_ do
		if self.widgets_[i] == widget then
			table.remove(self.widgets_, i)
			break
		end
	end
end

function Screen:paint(pos, char, fgcolor, bgcolor)
	self.framebuffer_:paint(pos, char, fgcolor, bgcolor)
end

function Screen:draw()
	self.framebuffer_:clear()
	for _, widget in ipairs(self.widgets_) do
		widget:draw()
	end
	self.framebuffer_:draw(self:monitor())
end

return Screen

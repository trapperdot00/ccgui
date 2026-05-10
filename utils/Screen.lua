--
-- Screen encapsulates a physical monitor/terminal
-- and allows Widget subclasses to be placed on it.
--
-- Widgets can be associated by the 'attach',
-- disassociated by the 'detach' method.
--
-- The (de)associations are duplex: the Screen knows its Widgets,
-- and each Widgets knows its Screen that it can draw on.
--
-- WARNING:
-- The (de)associations should be performed using Screen's methods.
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
-- Screen:clear()        : Clears the associated terminal/monitor's screen
--
-- ======================

local Screen = {}
Screen.__index = Screen

function Screen:new(monitor)
	return setmetatable({
		monitor_ = monitor,
		widgets_ = {},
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

function Screen:draw()
	self:monitor().clear()
	for _, widget in ipairs(self.widgets_) do
		widget:draw()
	end
end

return Screen

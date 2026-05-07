local Screen = {}
Screen.__index = Screen

-- ==== Interface ==== --
--
-- Screen:new(monitor)
-- Screen:del()
--
-- Screen:width()
-- Screen:height()
--
-- Screen:attach(widget)
-- Screen:detach(widget)
-- Screen:draw()
-- Screen:clear()
--
-- ======================

function Screen:new(monitor)
	return setmetatable({
		monitor = monitor,
		widgets = {},
	}, self)
end

function Screen:del()
	for _, widget in ipairs(self.widgets) do
		widget:detach(self)
	end
	self.monitor.setCursorPos(1, 1)
	self.monitor.clear()
end

function Screen:width()
	return ({self.monitor.getSize()})[1]
end

function Screen:height()
	return ({self.monitor.getSize()})[2]
end

function Screen:attach(widget)
	widget:attach(self)
	table.insert(self.widgets, widget)
end

function Screen:detach(widget)
	widget:detach(self)
	for i = 1, #self.widgets do
		if self.widgets[i] == widget then
			print('a')
			table.remove(self.widgets, i)
			break
		end
	end
end

function Screen:draw()
	self.monitor.clear()
	for _, widget in ipairs(self.widgets) do
		widget:draw()
	end
end

return Screen

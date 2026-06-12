--
-- A Button is a Widget that represents a clickable button
-- on the screen, with an action to be performed upon being clicked.
--
-- However, a Button instance alone cannot determine whether it has been
-- clicked, it is the responsibility of the user to check for click events,
-- and then call the corresponding button's callback function:
--
--     1. Create the selected buttons
--     2. Start a GUI draw-loop
--     3. At given intervals, check for click events with 'os.pullEvent()'
--     4. On a click event, create a Point instance from the click coordinates
--     5. Iterate over each Button, check whether the clicked area falls within
--        the Button's area with 'Button:intersects(pos)'
--     6. Execute the affected Button's callback function using 'Button:click()'
--
-- A Button corresponds to a rectangular area on the Screen.
--
-- ==== Interface ==== --
--
-- Button:new(pos, width, height, callback) : Constructs the Button
--
-- Button:width()                           : Returns the Button's width
-- Button:height()                          : Returns the Button's height
--
-- Button:intersects(pos)                   : Checks whether the given Point is inside the Button's area
-- Button:click()                           : Executes the held callable
-- Button:draw()                            : Draws itself on the Screen
--
-- ... and members inherited from Widget
--
-- ======================

local Widget    = require("ccgui.Widgets.Widget")
local Point     = require("ccgui.Point")
local Rectangle = require("ccgui.Widgets.Rectangle")

local Button    = setmetatable({}, { __index = Widget })
Button.__index  = Button

function Button:new(pos, width, height, callback)
	local data     = Widget.new(self, pos)
	data.width_    = width
	data.height_   = height
	data.callback_ = callback
	return data
end

function Button:width()
	return self.width_
end

function Button:height()
	return self.height_
end

function Button:intersects(pos)
	local ax = self:pos().x
	local bx = ax + self:width() - 1
	local ay = self:pos().y
	local by = ay + self:height() - 1
	local x_intersects = ax <= pos.x and pos.x <= bx
	local y_intersects = ay <= pos.y and pos.y <= by
	return x_intersects and y_intersects
end

function Button:click()
	self.callback_()
end

function Button:draw()
	for y = self:pos().y, self:pos().y + self:height() - 1 do
		for x = self:pos().x, self:pos().x + self:width() - 1 do
			local p = Point:new(x, y)
			self:paint(p, 'b')
		end
	end
end

return Button

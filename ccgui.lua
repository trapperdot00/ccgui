--
-- Imports every library module.
--
-- Users of this module can access the whole library
-- without [require]-ing each used module.
--

return {
	Point         = require("ccgui.Point"),
	Screen        = require("ccgui.Screen"),
	Button        = require("ccgui.Widgets.Button"),
	Function      = require("ccgui.Widgets.Function"),
	LabeledButton = require("ccgui.Widgets.LabeledButton"),
	Line          = require("ccgui.Widgets.Line"),
	Mark          = require("ccgui.Widgets.Mark"),
	Polyline      = require("ccgui.Widgets.Polyline"),
	Rectangle     = require("ccgui.Widgets.Rectangle"),
	Text          = require("ccgui.Widgets.Text"),
	Widget        = require("ccgui.Widgets.Widget"),
}

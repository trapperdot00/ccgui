--
-- Imports every library module.
--
-- Users of this module can access the whole library
-- without [require]-ing each used module.
--

return {
	Point         = require("utils.Point"),
	Screen        = require("utils.Screen"),
	Button        = require("Widgets.Button"),
	Function      = require("Widgets.Function"),
	LabeledButton = require("Widgets.LabeledButton"),
	Line          = require("Widgets.Line"),
	Mark          = require("Widgets.Mark"),
	Polyline      = require("Widgets.Polyline"),
	Rectangle     = require("Widgets.Rectangle"),
	Text          = require("Widgets.Text"),
	Widget        = require("Widgets.Widget"),
}

local site   = "https://raw.githubusercontent.com"
local user   = "trapperdot00"
local repo   = "ccgui"
local branch = "main"
local link = site .. '/' .. user .. '/' .. repo .. '/' .. branch

local wanted_files = {
	["."] = {
		"ccgui.lua",
	},
	["ccgui"] = {
		"FrameBuffer.lua",
		"Point.lua",
		"Screen.lua",
	},
	["ccgui/Widgets"] = {
		"Button.lua",
		"CompositeWidget.lua",
		"Function.lua",
		"LabeledButton.lua",
		"Line.lua",
		"Mark.lua",
		"Polyline.lua",
		"Rectangle.lua",
		"Text.lua",
		"Widget.lua",
	},
	["examples"] = {
		"example_0001.lua",
		"example_0002.lua",
		"example_0003.lua",
		"example_0004.lua",
		"example_0005.lua",
	}
}

for directory, files in pairs(wanted_files) do
	for _, file in ipairs(files) do
		local path = directory .. '/' .. file
		local file_link = link .. '/' .. path
		shell.execute("wget", file_link, path)
	end
end

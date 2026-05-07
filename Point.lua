local Point = {}
Point.__index = Point

function Point:new(x, y)
	return setmetatable({
		x = x,
		y = y,
	}, Point)
end

return Point

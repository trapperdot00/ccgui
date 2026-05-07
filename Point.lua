local Point = {}
Point.__index = Point

function Point:new(x, y)
	return setmetatable({
		x = math.floor(x),
		y = math.floor(y),
	}, Point)
end

return Point

--
-- A 2D Coordinate.
--
-- ==== Interface ==== --
--
-- Point:new(x, y) : Constructs a new Point from two numbers
-- Point.x         : x-coordinate data member
-- Point.y         : y-coordinate data member
--
-- Point + Point   : Adds the respective coordinates
-- Point - Point   : Subtracts the respective coordinates
-- Point * Number  : Multiplies each coordinate
-- Point / Number  : Divides each coordinate
--
-- =================== --

local Point     = {}
Point.__index   = Point

function Point:new(x, y)
	return setmetatable({
		x = math.floor(x),
		y = math.floor(y),
	}, Point)
end

Point.__add = function(p1, p2)
	return Point:new(p1.x + p2.x, p1.y + p2.y)
end

Point.__sub = function(p1, p2)
	return Point:new(p1.x - p2.x, p1.y - p2.y)
end

Point.__mul = function(p, n)
	return Point:new(p.x * n, p.y * n)
end

Point.__div = function(p, n)
	return Point:new(p.x / n, p.y / n)
end

return Point

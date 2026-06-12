--
-- A 2D Coordinate.
--
-- ==== Interface ==== --
--
-- Point:new(x, y) : Constructs a new Point from two numbers
-- Point.x         : x-coordinate data member
-- Point.y         : y-coordinate data member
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

return Point

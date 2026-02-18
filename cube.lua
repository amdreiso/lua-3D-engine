
local Engine = require "engine"
local mesh = Engine.mesh
local vec3 = Engine.vec3
local triangle = Engine.triangle

local Cube = {}

local m_cube = mesh()
m_cube.tris = {
	-- south
	triangle(vec3(-0.5,-0.5,-0.5), vec3(-0.5,0.5,-0.5), vec3(0.5,0.5,-0.5)),
	triangle(vec3(-0.5,-0.5,-0.5), vec3(0.5,0.5,-0.5), vec3(0.5,-0.5,-0.5)),

	-- east
	triangle(vec3(0.5,-0.5,-0.5), vec3(0.5,0.5,-0.5), vec3(0.5,0.5,0.5)),
	triangle(vec3(0.5,-0.5,-0.5), vec3(0.5,0.5,0.5), vec3(0.5,-0.5,0.5)),

	-- north
	triangle(vec3(0.5,-0.5,0.5), vec3(0.5,0.5,0.5), vec3(-0.5,0.5,0.5)),
	triangle(vec3(0.5,-0.5,0.5), vec3(-0.5,0.5,0.5), vec3(-0.5,-0.5,0.5)),

	-- west
	triangle(vec3(-0.5,-0.5,0.5), vec3(-0.5,0.5,0.5), vec3(-0.5,0.5,-0.5)),
	triangle(vec3(-0.5,-0.5,0.5), vec3(-0.5,0.5,-0.5), vec3(-0.5,-0.5,-0.5)),

	-- top
	triangle(vec3(-0.5,0.5,-0.5), vec3(-0.5,0.5,0.5), vec3(0.5,0.5,0.5)),
	triangle(vec3(-0.5,0.5,-0.5), vec3(0.5,0.5,0.5), vec3(0.5,0.5,-0.5)),

	-- bottom
	triangle(vec3(0.5,-0.5,0.5), vec3(-0.5,-0.5,0.5), vec3(-0.5,-0.5,-0.5)),
	triangle(vec3(0.5,-0.5,0.5), vec3(-0.5,-0.5,-0.5), vec3(0.5,-0.5,-0.5)),
}

function Cube.create(id, x, y, z)
	return {
		mesh = Engine.mesh(),
		pos = vec3(x, y, z),
		id = id
	}
end

local function addTri(m, a, b, c)
  table.insert(m.tris, triangle(a, b, c))
end

function Cube.faceFront(m, x, y, z)
	local h = 1

	local v4 = vec3(x-h, y-h, z+h)
	local v5 = vec3(x+h, y-h, z+h)
	local v6 = vec3(x+h, y+h, z+h)
	local v7 = vec3(x-h, y+h, z+h)

	addTri(m, v4, v5, v6)
	addTri(m, v4, v6, v7)
end

function Cube.faceBack(m, x, y, z)
	local h = 1

	local v0 = vec3(x-h, y-h, z-h)
	local v1 = vec3(x+h, y-h, z-h)
	local v2 = vec3(x+h, y+h, z-h)
	local v3 = vec3(x-h, y+h, z-h)

	addTri(m, v0, v2, v1)
	addTri(m, v0, v3, v2)
end

function Cube.faceRight(m, x, y, z)
	local h = 1

	local v1 = vec3(x+h, y-h, z-h)
	local v5 = vec3(x+h, y-h, z+h)
	local v6 = vec3(x+h, y+h, z+h)
	local v2 = vec3(x+h, y+h, z-h)

	addTri(m, v1, v5, v6)
	addTri(m, v1, v6, v2)
end

function Cube.faceLeft(m, x, y, z)
	local h = 1

	local v0 = vec3(x-h, y-h, z-h)
	local v4 = vec3(x-h, y-h, z+h)
	local v7 = vec3(x-h, y+h, z+h)
	local v3 = vec3(x-h, y+h, z-h)

	addTri(m, v0, v7, v4)
	addTri(m, v0, v3, v7)
end

function Cube.faceTop(m, x, y, z)
	local h = 1

	local v3 = vec3(x-h, y+h, z-h)
	local v2 = vec3(x+h, y+h, z-h)
	local v6 = vec3(x+h, y+h, z+h)
	local v7 = vec3(x-h, y+h, z+h)

	addTri(m, v3, v2, v6)
	addTri(m, v3, v6, v7)
end

function Cube.faceBottom(m, x, y, z)
	local h = 1

	local v0 = vec3(x-h, y-h, z-h)
	local v1 = vec3(x+h, y-h, z-h)
	local v5 = vec3(x+h, y-h, z+h)
	local v4 = vec3(x-h, y-h, z+h)

	addTri(m, v0, v5, v1)
	addTri(m, v0, v4, v5)
end

function Cube.get(id)
	local components = {}
	local min = 0.6
	if id == 0 then
		components.color = {1, min, min}
	elseif id == 1 then
		components.color = {min, 1, min}
	elseif id == 2 then
		components.color = {min, min, 1}
	end
	return components
end

return Cube



local Camera 										= require "camera"
local Engine 										= require "engine"
local Cube 											= require "cube"
local World											= require "world"

local vec3 											= Engine.vec3
local vec3add 									= Engine.vec3add
local vec3sub 									= Engine.vec3sub
local vec3cross 								= Engine.vec3cross
local vec3dot										= Engine.vec3dot
local triangle 									= Engine.triangle
local projection 								= Engine.projection
local toScreen 									= Engine.toScreen
local drawTriangle 							= Engine.drawTriangle
local mesh 											= Engine.mesh
local multiplyMatrixVector			= Engine.multiplyMatrixVector

local cam = Camera:Init()
cam:SetPosition(0, 0, -2)

local aspect = love.graphics.getHeight() / love.graphics.getWidth()
local matProj = projection(cam.fov, aspect, 1, 1000)

local world = World:Init()

world:CreateCube(0, 0, 0, 5)
world:CreateCube(1, 0, 0, 6)
world:CreateCube(2, 0, 0, 7)

local function rotate(v, a)
	local res = vec3()
	local c = math.cos(a)
	local s = math.sin(a)
	res.x = v.x * c - v.z * s
	res.y = v.y
	res.z = v.x * s + v.z * c
	return res
end

local function translate_z(v, z)
	return vec3(v.x, v.y, v.z + z)
end

function love.resize(w, h)
	aspect = love.graphics.getHeight() / love.graphics.getWidth()
	matProj = projection(90, aspect, 1, 50)
end

function love.load()
	love.window.setMode(1280, 720)
	love.mouse.setRelativeMode(true)

	local w, h = love.graphics.getDimensions()
	aspect = h / w
	matProj = projection(cam.fov, aspect, 1, 1000)
end

local theta = 0
local deltaTime = 0
local wireframe = false

function love.update(dt)
	deltaTime = dt
	theta = theta + 1 * dt
	cam:Update(dt)
end

local triDepth = {}

function love.draw()
	love.graphics.clear({0.1, 0.1, 0.1})
	triDepth = {}

	for key, cube in pairs(world.cubes) do
		local color = Cube.get(cube.id).color

		for _, tri in ipairs(cube.mesh.tris) do
			local v1 = tri.p[1]
			local v2 = tri.p[2]
			local v3 = tri.p[3]

			v1 = vec3(v1.x + cube.pos.x, v1.y + cube.pos.y, v1.z + cube.pos.z)
			v2 = vec3(v2.x + cube.pos.x, v2.y + cube.pos.y, v2.z + cube.pos.z)
			v3 = vec3(v3.x + cube.pos.x, v3.y + cube.pos.y, v3.z + cube.pos.z)

			v1 = cam:Apply(v1)
			v2 = cam:Apply(v2)
			v3 = cam:Apply(v3)

			if v1.z <= 0 or v2.z <= 0 or v3.z <= 0 then
				goto skip
			end

			local depth = (v1.z + v2.z + v3.z) / 3

			table.insert(triDepth, {
				v1 = v1,
				v2 = v2,
				v3 = v3,
				depth = depth,
				color = color
			})

			::skip::
		end
	end

	table.sort(triDepth, function(a, b)
		return a.depth > b.depth
	end)

	for _, t in ipairs(triDepth) do
		local p1 = multiplyMatrixVector(t.v1, matProj)
		local p2 = multiplyMatrixVector(t.v2, matProj)
		local p3 = multiplyMatrixVector(t.v3, matProj)

		p1 = toScreen(p1)
		p2 = toScreen(p2)
		p3 = toScreen(p3)

		if not wireframe then
			Engine.drawPolygon(p1, p2, p3, t.color)
		elseif wireframe then
			drawTriangle(p1, p2, p3)
		end
	end

	-- Draw red dot
	local cx = love.graphics.getWidth() / 2
	local cy = love.graphics.getHeight() / 2
	local cs = 2
	love.graphics.setColor({1, 1, 1})
	love.graphics.rectangle("fill", cx, cy, cs, cs)

	love.graphics.print("a bad graphics engine", 0, 0)
	love.graphics.print(
		"x: " .. cam.pos.x .. " y: " .. cam.pos.y .. " z: " .. cam.pos.z, 0, 12
	)
	love.graphics.print("yaw: " .. cam.yaw .. " pitch: " .. cam.pitch, 0, 24)
end

function love.keypressed(key)
	if key == "p" then
		wireframe = not wireframe
	end
end


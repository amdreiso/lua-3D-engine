
local Engine = require "engine"
local Cube = require "cube"

local World = {
	cubes = {},
}
World.__index = World

function World:Init()
	local world = setmetatable({}, World)
	return world
end

function World:CreateCube(id, x, y, z)
	local c = Cube.create(id, x, y, z)
	self.cubes[World.keyGrid(x, y, z)] = c

	self:BuildCubeFaces(x, y, z)

	self:UpdateNeighbor(x+1, y, z)
	self:UpdateNeighbor(x-1, y, z)
	self:UpdateNeighbor(x, y+1, z)
	self:UpdateNeighbor(x, y-1, z)
	self:UpdateNeighbor(x, y, z+1)
	self:UpdateNeighbor(x, y, z-1)
end

function World:BuildCubeFaces(x, y, z)
	local cube = self.cubes[self.keyGrid(x,y,z)]
	if not cube then return end

	cube.mesh.tris = {}

	if not self:HasCube(x+1, y, z) then Cube.faceRight(cube.mesh,x,y,z) end
	if not self:HasCube(x-1, y, z) then Cube.faceLeft(cube.mesh,x,y,z) end
	if not self:HasCube(x, y+1, z) then Cube.faceTop(cube.mesh,x,y,z) end
	if not self:HasCube(x, y-1, z) then Cube.faceBottom(cube.mesh,x,y,z) end
	if not self:HasCube(x, y, z+1) then Cube.faceFront(cube.mesh,x,y,z) end
	if not self:HasCube(x, y, z-1) then Cube.faceBack(cube.mesh,x,y,z) end
end

function World:UpdateNeighbor(x, y, z)
	if self:HasCube(x, y, z) then
		self:BuildCubeFaces(x, y, z)
	end
end


function World.keyGrid(x, y, z)
	return x .. "," .. y .. "," .. z
end

function World:HasCube(x, y, z)
	return self.cubes[self.keyGrid(x,y,z)] ~= nil
end

return World


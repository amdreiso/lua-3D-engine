
local Engine = require "engine"
local vec3 = Engine.vec3

local Camera = {
	pos = vec3(),
	yaw = 0,
	pitch = 0,
	sensitivity = 0.010,

	speed = 3,
	fov = 70,
}
Camera.__index = Camera

function Camera:Init()
	local this = setmetatable({}, Camera)
	return this
end

function Camera:SetPosition(x, y, z)
	self.pos = vec3(x or 0, y or 0, z or 0)
	print("Camera set position to", x, y, z)
end

local mouseDX = 0
local mouseDY = 0

function love.mousemoved(x, y, dx, dy)
	mouseDX = dx
	mouseDY = dy
end

function Camera:Update(dt)
	self.yaw   = self.yaw   + mouseDX * self.sensitivity
	self.pitch = self.pitch + mouseDY * self.sensitivity

	mouseDX = 0
	mouseDY = 0

	local limit = math.rad(89)

	if self.pitch >  limit then self.pitch =  limit end
	if self.pitch < -limit then self.pitch = -limit end

	local spd = self.speed * dt

	if love.keyboard.isDown("lctrl") then
		spd = spd * 4
	end

	local sinY = math.sin(self.yaw)
	local cosY = math.cos(self.yaw)

	if love.keyboard.isDown("w") then
		self.pos.x = self.pos.x + sinY * spd
		self.pos.z = self.pos.z + cosY * spd
	end

	if love.keyboard.isDown("s") then
		self.pos.x = self.pos.x - sinY * spd
		self.pos.z = self.pos.z - cosY * spd
	end

	if love.keyboard.isDown("a") then
		self.pos.x = self.pos.x - cosY * spd
		self.pos.z = self.pos.z + sinY * spd
	end

	if love.keyboard.isDown("d") then
		self.pos.x = self.pos.x + cosY * spd
		self.pos.z = self.pos.z - sinY * spd
	end

	if love.keyboard.isDown("space") then
		self.pos.y = self.pos.y + spd
	end

	if love.keyboard.isDown("lshift") then
		self.pos.y = self.pos.y - spd
	end

end

function Camera:Apply(v)
	local r = vec3(v.x - self.pos.x, v.y - self.pos.y, v.z - self.pos.z)
	r = Engine.rotateVecY(r, -self.yaw)
	r = Engine.rotateVecX(r, -self.pitch)
	return r
end

return Camera


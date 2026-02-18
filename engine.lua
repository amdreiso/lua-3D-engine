
local Engine = {}
Engine.__index = Engine

function Engine.vec3sub(a, b)
	return Engine.vec3(a.x - b.x, a.y - b.y, a.z - b.z)
end

function Engine.vec3cross(a, b)
	return Engine.vec3(
		a.y * b.z - a.z * b.y,
		a.z * b.x - a.x * b.z,
		a.x * b.y - a.y * b.x
	)
end

function Engine.vec3dot(a, b)
	return a.x * b.x + a.y * b.y + a.z * b.z
end

function Engine.vec3(x, y, z)
	return {
		x = x or 0,
		y = y or 0,
		z = z or 0
	}
end

function Engine.mat4()
	local m = {}
	for i=1, 4 do
		m[i] = {0, 0, 0, 0}
	end
	return m
end

function Engine.multiplyMatrixVector(i, m)
	local o = Engine.vec3(0,0,0)

	o.x = i.x * m[1][1] + i.y * m[2][1] + i.z * m[3][1] + m[4][1]
	o.y = i.x * m[1][2] + i.y * m[2][2] + i.z * m[3][2] + m[4][2]
	o.z = i.x * m[1][3] + i.y * m[2][3] + i.z * m[3][3] + m[4][3]

	local w = i.x * m[1][4] + i.y * m[2][4] + i.z * m[3][4] + m[4][4]

	if w ~= 0 then
		o.x = o.x / w
		o.y = o.y / w
		o.z = o.z / w
	end

	return o
end

function Engine.triangle(v1, v2, v3)
	return {
		p = {v1, v2, v3}
	}
end

function Engine.projection(fov, aspect, near, far)
	local m = Engine.mat4()

	local fovRad = 1 / math.tan(fov * 0.5 / 180 * math.pi)

	m[1][1] = aspect * fovRad
	m[2][2] = fovRad
	m[3][3] = far / (far - near)
	m[4][3] = (-far * near) / (far - near)
	m[3][4] = 1
	m[4][4] = 0

	return m
end

function Engine.toScreen(v)
	local w = love.graphics.getWidth()
	local h = love.graphics.getHeight()

	return {
		x = (v.x + 1) / 2 * w,
		y = (1 - v.y) / 2 * h
	}
end

function Engine.drawTriangle(p1,p2,p3)
	love.graphics.line(p1.x,p1.y,p2.x,p2.y)
	love.graphics.line(p2.x,p2.y,p3.x,p3.y)
	love.graphics.line(p3.x,p3.y,p1.x,p1.y)
end

function Engine.drawPolygon(p1, p2, p3, color)
	love.graphics.setColor(color or {0, 0, 0})
	love.graphics.polygon("fill", p1.x, p1.y, p2.x, p2.y, p3.x, p3.y)
end

function Engine.mesh()
	return {
		tris = {}
	}
end

function Engine.rotateVecX(v, a)
	local c = math.cos(a)
	local s = math.sin(a)

	return Engine.vec3(
		v.x,
		v.y * c - v.z * s,
		v.y * s + v.z * c
	)
end

function Engine.rotateVecY(v, a)
	local c = math.cos(a)
	local s = math.sin(a)

	return Engine.vec3(
		v.x * c + v.z * s,
		v.y,
		-v.x * s + v.z * c
	)
end

return Engine


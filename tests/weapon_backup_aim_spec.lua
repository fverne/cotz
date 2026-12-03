local sourceMath = dofile("tests/helpers/source_math.lua")
local AngleMeta = getmetatable(Angle())
local VectorMeta = getmetatable(Vector())

function VectorMeta:LengthSqr() return self:Dot(self) end

function AngleMeta:Forward() return sourceMath.toMatrix(self)[1] end
function AngleMeta:Right() return -sourceMath.toMatrix(self)[2] end
function AngleMeta:Up() return sourceMath.toMatrix(self)[3] end

local function cross(a, b)
	return Vector(a.y * b.z - a.z * b.y, a.z * b.x - a.x * b.z, a.x * b.y - a.y * b.x)
end

local function rotated(direction, axis, degrees)
	local radians = math.rad(degrees)
	return direction * math.cos(radians) + cross(axis, direction) * math.sin(radians)
		+ axis * (axis:Dot(direction) * (1 - math.cos(radians)))
end

function AngleMeta:RotateAroundAxis(axis, degrees)
	local forward = rotated(self:Forward(), axis, degrees)
	local up = rotated(self:Up(), axis, degrees)
	local yaw = math.atan(forward.y, forward.x)
	local pitch = math.atan(-forward.z, math.sqrt(forward.x ^ 2 + forward.y ^ 2))
	local roll = math.atan(up.x * math.sin(yaw) - up.y * math.cos(yaw), up.z / math.cos(pitch))
	self.p, self.y, self.r = math.deg(pitch), math.deg(yaw), math.deg(roll)
end

local function aimFrame(ang, flip)
	local frame = Angle()
	local side = flip and -1 or 1
	frame:RotateAroundAxis(frame:Right(), ang.x)
	frame:RotateAroundAxis(frame:Up(), ang.y * side)
	frame:RotateAroundAxis(frame:Forward(), ang.z * side)
	return frame
end

local function sightPoint(localPoint, pos, frame, flip)
	local side = flip and -1 or 1
	return frame:Forward() * (localPoint.x + pos.y)
		+ frame:Right() * ((pos.x - localPoint.y) * side)
		+ frame:Up() * (localPoint.z + pos.z)
end

SWEP = {}
dofile("lua/weapons/cw_base/cl_cotzbackupaim.lua")

local reticlesDrawn = 0
CustomizableWeaponry = {
	findAttachment = function() return {cotzCantedDot = true} end,
}
surface = {
	SetDrawColor = function() end,
	DrawRect = function(x, y, width, height)
		assert(x + width * 0.5 == 960 and y + height * 0.5 == 540)
		reticlesDrawn = reticlesDrawn + 1
	end,
}

for _, flip in ipairs({false, true}) do
	local pos, ang = Vector(-6.3, -9.2, 4.1), Vector(-7, 10, 4)
	local weapon = setmetatable({
		dt = {M203Active = false},
		ViewModelFlip = flip,
		AimPos = pos,
		AimAng = ang,
		CurIronsightPos = pos,
		CurIronsightAng = ang,
		GetCotzOpticSideExtent = function(self) return self.opticEdge end,
		GetCotzIntegratedScope = function(self) return self.integratedScope end,
	}, {__index = SWEP})
	assert(weapon:CanUseCotzBackupAim())
	weapon:ToggleCotzBackupAim()
	assert(weapon:IsUsingCotzBackupAim())
	local ironFrame = aimFrame(ang, flip)
	local backupFrame = aimFrame(weapon.AimAng, flip)
	local side = flip and -1 or 1
	for _, distance in ipairs({5, 23}) do
		local point = Vector(distance, pos.x, -pos.z)
		local ironPoint = sightPoint(point, pos, ironFrame, flip)
		local backupPoint = sightPoint(point, weapon.AimPos, backupFrame, flip)
		local offset = (backupPoint - ironPoint):Dot(backupFrame:Right()) * side
		assert(math.abs(offset + 2) < 1e-6, "the canted pose must shift the sights off the center ray")
		assert(backupPoint.z < ironPoint.z, "the offset must lower the weapon in either handedness")
	end
	assert(weapon.AimPos.y == pos.y and weapon.AimAng.z == ang.z - 45)
	weapon:ToggleCotzBackupAim()
	assert(not weapon:IsUsingCotzBackupAim() and weapon.AimPos == pos and weapon.AimAng == ang)

	local scopePos, scopeAng = Vector(-8, -12, 1), Vector(-7, 10, 4)
	weapon.AimPos, weapon.AimAng = scopePos, scopeAng
	weapon.opticEdge = 12
	weapon:ToggleCotzBackupAim()
	assert(weapon.AimPos.x + weapon.opticEdge == -0.75, "a wide scope must clear the view ray")
	assert(weapon.AimAng.z == ang.z - 45, "scope width changes the offset without changing the cant")
	weapon:ToggleCotzBackupAim()
	assert(weapon.AimPos == scopePos and weapon.AimAng == scopeAng, "return to the primary scope")

	weapon.opticEdge = nil
	weapon.integratedScope = true
	weapon:ToggleCotzBackupAim()
	assert(weapon.AimPos.x == scopePos.x - 3.5, "a fixed scope gets extra clearance")
	weapon:ToggleCotzBackupAim()
	weapon.integratedScope = nil
	weapon.AimPos, weapon.AimAng = pos, ang

	local authoredPos, authoredAng = Vector(-4, 0, 0.5), Vector(0, 0, 40)
	weapon.SightBackUpPos, weapon.SightBackUpAng = authoredPos, authoredAng
	local fittedPos, fittedAng = Vector(9, -1, 3), Vector(0, 0, -45)
	weapon.AttachmentModelsVM = {test = {backupPos = fittedPos, backupAng = fittedAng}}
	weapon:SetCotzCantedSight("test")
	weapon:ToggleCotzBackupAim()
	assert(weapon.AimPos == fittedPos and weapon.AimAng == fittedAng, "keep a fitted canted optic's own aim")

	local before = reticlesDrawn
	weapon.BlendPos, weapon.BlendAng = fittedPos, ang
	weapon:DrawCotzCantedReticle(1920, 1080)
	assert(reticlesDrawn == before, "the dot waits for the weapon to roll into position")
	weapon.BlendAng = fittedAng
	weapon:DrawCotzCantedReticle(1920, 1080)
	assert(reticlesDrawn == before + 1, "the aligned canted optic shows its dot")

	weapon:SetCotzCantedSight()
	assert(not weapon:IsUsingCotzBackupAim() and weapon.AimPos == pos and weapon.AimAng == ang)
	weapon:ToggleCotzBackupAim()
	assert(weapon.AimPos == authoredPos and weapon.AimAng == authoredAng, "detach restores the authored backup")
end

print("weapon_backup_aim_spec passed")

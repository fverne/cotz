local sourceMath = dofile("tests/helpers/source_math.lua")

local function loadSection(path, first, last)
	local file = assert(io.open(path))
	local source = file:read("*a")
	file:close()
	local start = assert(source:find(first, 1, true))
	local finish = assert(source:find(last, start, true))

	return source:sub(start, finish - 1)
end

local function close(actual, expected)
	assert(math.abs(actual - expected) < 0.000001, ("%f != %f"):format(actual, expected))
end

local angleMethods = getmetatable(Angle()).__index
function angleMethods:Forward() return sourceMath.toMatrix(self)[1] end
function angleMethods:Right() return -sourceMath.toMatrix(self)[2] end
function angleMethods:Up() return sourceMath.toMatrix(self)[3] end

SWEP = {}
Color = function(r, g, b, a) return {r = r, g = g, b = b, a = a or 255} end
assert(load(loadSection("lua/weapons/cw_base/cl_model.lua", "local RETICLE_TEXTURE_OFFSETS",
	"function SWEP:getDifferenceToAimPos")))()
dofile("lua/weapons/cw_base/sh_attachments.lua")
assert(load(loadSection("lua/weapons/cw_base/sh_general.lua", "function SWEP:getSightColor",
	"function SWEP:isReloadingM203")))()

local camera = Angle(20, 40, 5)
local eye = Vector(8, -15, 2)
local spritePos, spriteColor
EyeAngles = function() return camera end
EyePos = function() return eye end
-- Garry's Mod has no MATERIAL_VAR_IGNOREZ global, and bit.bor rejects nil.
bit = {bor = function(a, b)
	assert(type(a) == "number" and type(b) == "number", "bad argument to 'bor'")
	return a | b
end}
cam = {IgnoreZ = function() error("the reticle must not change the viewmodel pass's depth state") end}
local boundMaterial
render = {
	SetMaterial = function(material) boundMaterial = material end,
	DrawSprite = function(pos, _, _, color) spritePos, spriteColor = pos, color end,
}
local reticleFlags = 16
local reticleMaterial = {
	GetInt = function(_, key) assert(key == "$flags") return reticleFlags end,
	SetInt = function(_, key, value) assert(key == "$flags") reticleFlags = value end,
}
local weapon = setmetatable({
	isAiming = function() return true end,
	isReticleActive = function() return true end,
	getDifferenceToAimPos = function() return 1 end,
	getSightColor = function() return Color(255, 75, 75) end,
	getReticleAngles = function() return Angle(0, 0, 0) end,
}, {__index = SWEP})
local attachment = {name = "dot", _reticleSize = 1, _reticle = reticleMaterial}
weapon:DrawCotzReticleSprite(attachment, Vector(), Vector(), "dot")
-- The material skips the depth test so the c_hands drawn after the reticle keep their depth.
assert(boundMaterial == reticleMaterial and reticleFlags == 16 | 32768, "reticle material must ignore depth")
local dot = spritePos + camera:Right() * (0.5 / 32) - camera:Up() * (0.5 / 32)
close((dot - (eye + camera:Forward() * 100)):Length(), 0)

weapon.freeAimOn = true
weapon:DrawCotzReticleSprite(attachment, Vector(), Vector(), "dot")
dot = spritePos + camera:Right() * (0.5 / 32) - camera:Up() * (0.5 / 32)
close((dot - (eye + Vector(100, 0, 0))):Length(), 0)

local rect
surface = {
	SetTexture = function() end,
	DrawTexturedRect = function(...) rect = {...} end,
}
local drawScopeTexture = assert(load(loadSection("lua/weapons/cw_base/cl_hud.lua",
	"local function drawScopeTexture", "function SWEP:DrawHUD") .. "return drawScopeTexture"))()
local chevron = {tex = 1, offset = {0, 0}, center = {0, 2 / 512}}
local screenWidth, screenHeight = 2560, 1080
drawScopeTexture(chevron, (screenWidth - screenHeight) * 0.5, 0, screenHeight, screenHeight)
close(rect[1] + rect[3] * 0.5, screenWidth * 0.5)
close(rect[2] + rect[4] * (0.5 + chevron.center[2]), screenHeight * 0.5)

local registered
CLIENT = true
CustomizableWeaponry = {
	textColors = {},
	registerAttachment = function(_, value) registered = value end,
}
surface.GetTextureID = function(path) return path end
surface.SetDrawColor = function() end
surface.DrawTexturedRectRotated = function() end
local reticleRect
surface.DrawTexturedRectUV = function(...) reticleRect = {...} end
Material = function() return {} end
ScrW = function() return screenWidth end
ScrH = function() return screenHeight end
FrameTime = function() return 1 end
function math.Approach(_, target) return target end
cam.Start2D = function() end
cam.End2D = function() end
function angleMethods:RotateAroundAxis(_, degrees) close(degrees, 0) end

local defaultTint = Color(255, 75, 75)
CustomizableWeaponry.colorableParts = {
	COLOR_TYPE_SIGHT = 1,
	defaultColors = {{color = defaultTint, display = "Red"}},
	makeColorDisplayText = function(_, display) return display end,
}
CustomizableWeaponry.callbacks = {processCategory = function() end}
CustomizableWeaponry.knownVariableTexts = {}
dofile("lua/cw/shared/attachments/md_gamma_romeo8.lua")
local romeo8 = {name = "md_cotz_romeo8", cotzSource = registered.name}
for key, value in pairs(registered) do
	if romeo8[key] == nil then romeo8[key] = value end
end
registered._reticle = reticleMaterial
CustomizableWeaponry.registeredAttachmentsSKey = {[romeo8.name] = romeo8}
CustomizableWeaponry.findAttachment = function(self, id) return self.registeredAttachmentsSKey[id] end
local sightWeapon = setmetatable({
	Attachments = {{atts = {romeo8.name}}},
	AttachmentModelsVM = {[romeo8.name] = {}},
	ActiveAttachments = {},
	elementRender = {},
	GammaRomeo8Pos = Vector(),
	GammaRomeo8Ang = Vector(),
	getDifferenceToAimPos = function() return 0.95 end,
	getSightColor = SWEP.getSightColor,
	GetCotzAttachment = function(_, optic) return optic end,
	GetCotzAttachmentMagnification = function() return 1 end,
	ApplyCotzSightView = function() end,
	addStatModifiers = function() end,
	checkAttachmentDependency = function() end,
	updateAttachmentPositions = function() end,
	recalculateStats = function() end,
	resetAimToIronsights = function() end,
}, {__index = weapon})
sightWeapon:setupReticleColors()
local customTint = Color(100, 255, 100)
sightWeapon.SightColors[romeo8.name].color = customTint
assert(sightWeapon:_attach(1, 1))
sightWeapon.reticleFunc(sightWeapon)
assert(spriteColor.r == customTint.r and spriteColor.g == customTint.g and spriteColor.b == customTint.b,
	"Romeo8 should render with the installed attachment's chosen color")
assert(spriteColor.a < 255 and customTint.a == 255, "reticle fade must leave the chosen color intact")
sightWeapon.SightColors[romeo8.name] = nil
sightWeapon.reticleFunc(sightWeapon)
assert(spriteColor.r == defaultTint.r and spriteColor.g == defaultTint.g and spriteColor.b == defaultTint.b,
	"a missing color entry should use the default reticle color")
sightWeapon:resetPostDetach(romeo8, sightWeapon.Attachments[1])
assert(not sightWeapon.reticleAttachmentName and not sightWeapon.reticleFunc, "detach must clear the active reticle")

local view
local targetDepth, clipping = 0, false
render.PushRenderTarget = function(_, _, _, width, height)
	assert(width == height)
	targetDepth = targetDepth + 1
end
render.PopRenderTarget = function() targetDepth = targetDepth - 1 end
DisableClipping = function(disabled)
	local wasDisabled = clipping
	clipping = disabled

	return wasDisabled
end
render.RenderView = function(cameraData) view = cameraData end
render.ComputeLighting = function() return {1, 1, 1} end

local scope = {
	ACOGAxisAlign = {right = 0, up = 0, forward = 0},
	BlendAng = Vector(),
	Owner = {
		EyeAngles = function() return Angle() end,
		GetShootPos = function() return Vector() end,
	},
	canUseComplexTelescopics = function() return true end,
	canSeeThroughTelescopics = function() return true end,
	getTelescopeAngles = function() error("scope must use the supplied scene camera") end,
	getRenderTargetSize = function(self) return self.size end,
}
local scopeOrigin, scopeAngles = Vector(5, 10, 15), Angle(-20, 35, 0)
for _, id in ipairs({"md_acog", "md_acog_fixed"}) do
	dofile("lua/cw/shared/attachments/" .. id .. ".lua")
	for _, size in ipairs({256, 1024}) do
		scope.size = size
		registered.drawRenderTarget(scope, scopeOrigin, scopeAngles)
		assert(view.origin == scopeOrigin and view.angles.p == -20 and view.angles.y == 35)
		assert(view.w == size and view.h == size and view.aspectratio == 1)
		assert(targetDepth == 0 and not clipping, "scope must restore the scene viewport and clipping")
		close(reticleRect[1] + reticleRect[3] * 0.5, size * 0.5)

		local topUV, bottomUV = reticleRect[6], reticleRect[8]
		local chevronUV = 0.5 + 2.5 / 512
		local projectedY = reticleRect[2] + reticleRect[4] * (chevronUV - topUV) / (bottomUV - topUV)
		close(projectedY, size * 0.5)
	end
end

local rotations
function angleMethods:RotateAroundAxis(_, degrees)
	rotations[#rotations + 1] = degrees
end

local calibratedScopes = {
	{"md_pso1", "PSO1AxisAlign", {right = 0, up = 0, forward = 0}},
	{"md_pso1", "PSO1AxisAlign", {right = 0, up = 0, forward = 90}},
	{"md_acog", "ACOGAxisAlign", {right = 0, up = 0, forward = -8}},
	{"md_nightforce_nxs", "NXSAlign", {right = 0, up = 0, forward = 45}},
	{"md_schmidt_shortdot", "SchmidtShortDotAxisAlign", {right = 180, up = 180, forward = 180}},
	{"md_gamma_posp", "GammaPospAxisAlign", {right = 0, up = 0, forward = 6}},
}
surface.DrawRect = function() end
for _, case in ipairs(calibratedScopes) do
	local id, field, align = table.unpack(case)
	dofile("lua/cw/shared/attachments/" .. id .. ".lua")
	scope[field] = align
	for _, freeAim in ipairs({false, true}) do
		scope.freeAimOn = freeAim
		rotations = {}
		view = nil
		registered.drawRenderTarget(scope, scopeOrigin, scopeAngles)
		assert(view and view.origin == scopeOrigin)
		assert(#rotations == 3 and rotations[1] == align.right and rotations[2] == align.up
			and rotations[3] == align.forward, id .. " must use the lens calibration in both aim modes")
	end
end

local apertures = dofile("lua/cotz/optic_apertures.lua")
local environment = setmetatable({
	SWEP = SWEP,
	OPTIC_APERTURES = apertures,
	Ang0 = Angle(),
}, {__index = _G})
assert(load(loadSection("lua/weapons/cw_base/cl_model.lua",
	"local function offsetAttachment", "function SWEP:_drawAttachmentModel"), nil, "t", environment))()
local vectors = getmetatable(Vector()).__index
function vectors:LengthSqr() return self:Dot(self) end
function math.Clamp(value, minimum, maximum) return math.max(minimum, math.min(maximum, value)) end

local opticPath = "models/cw2/attachments/microt1.mdl"
local origin = eye + camera:Forward() * 5 - camera:Right() * 0.3 + camera:Up() * 0.2
local current = origin
local cached = 0
weapon.CW_VM = {
	GetPos = function() return current end,
	SetPos = function(_, value) current = value end,
	InvalidateBoneCache = function() cached = cached + 1 end,
	SetupBones = function() cached = cached + 1 end,
}
weapon.getStaticMountOrientation = function()
	return current, Angle()
end
weapon.getBoneOrientation = function()
	error("centering must use the rendered static slide mount")
end
weapon.ActualSightPos = Vector(1, 2, 3)
weapon.AimPos = weapon.ActualSightPos
weapon.BlendPos = weapon.AimPos
weapon.freeAimOn = false
weapon.IsUsingCotzBackupAim = function(self) return self.usingBackup == true end
weapon.cotzAimModel = {
	active = true, model = opticPath,
	pos = Vector(), angle = Angle(), size = Vector(0.3, 0.3, 0.3), _staticRel = true,
}

weapon:CenterCotzOptic()
local center = current + apertures[opticPath] * weapon.cotzAimModel.size
local fromEye = center - eye
close(fromEye:Dot(camera:Right()), 0)
close(fromEye:Dot(camera:Up()), 0)
close((current - origin):Dot(camera:Forward()), 0)
assert(cached == 2, "moving the viewmodel must rebuild its mount bones before drawing")

current = origin
weapon.usingBackup = true
weapon:CenterCotzOptic()
assert(current == origin, "backup sights can share a primary position while using their own angle")
weapon.usingBackup = false
weapon.freeAimOn = true
weapon:CenterCotzOptic()
assert(current == origin, "Free Aim must keep its weapon-relative pose")

local boundsMin, boundsMax = Vector(-4, -2, -1), Vector(5, 3, 2)
local mountPos, mountAng = origin + Vector(0, -2, 0), Angle(0, 30, 45)
weapon.cotzAimModel.ent = {
	GetModelBounds = function() return boundsMin, boundsMax end,
}
weapon.CW_VM.GetRight = function() return Angle():Right() end
weapon.getStaticMountOrientation = function() return mountPos, mountAng end
IsValid = function(entity) return entity ~= nil end

for _, flip in ipairs({false, true}) do
	weapon.ViewModelFlip = flip
	local right = weapon.CW_VM:GetRight() * (flip and -1 or 1)
	local edge = -math.huge
	for _, x in ipairs({boundsMin.x, boundsMax.x}) do
		for _, y in ipairs({boundsMin.y, boundsMax.y}) do
			for _, z in ipairs({boundsMin.z, boundsMax.z}) do
				local point = LocalToWorld(Vector(x, y, z) * weapon.cotzAimModel.size, Angle(), mountPos, mountAng)
				edge = math.max(edge, (point - origin):Dot(right))
			end
		end
	end
	close(weapon:GetCotzOpticSideExtent(), edge)
end

print("weapon reticle spec passed")

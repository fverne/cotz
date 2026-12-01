-- Shared setup for the No More Room in Hell melee ports, which used TFA's NMRiH melee base before moving to
-- cw_cotz_melee_base. Their placement data keeps TFA's formats: Offset places the world model from the right
-- hand bone, and ViewModelBoneMods poses viewmodel bones.
AddCSLuaFile()

SWEP.Base = "cw_cotz_melee_base"
SWEP.PrintName = "COTZ NMRiH melee base"
SWEP.Spawnable = false
SWEP.AdminSpawnable = false

SWEP.MiscHitSounds = {"Weapon_Melee.Impact_Generic"}
SWEP.MaterialHitSounds = {
	[MAT_METAL] = {"Weapon_Melee.Impact_Metal"},
	[MAT_GRATE] = {"Weapon_Melee.Impact_Metal"},
	[MAT_COMPUTER] = {"Weapon_Melee.Impact_Metal"},
	[MAT_VENT] = {"Weapon_Melee.Impact_Metal"},
	[MAT_TILE] = {"Weapon_Melee.Impact_Brick"},
	[MAT_WOOD] = {"Weapon_Melee.Impact_Wood"},
	[MAT_CONCRETE] = {"Weapon_Melee.Impact_Concrete"},
	[MAT_EGGSHELL] = {"Weapon_Melee.Impact_Cardboard"},
	[MAT_DEFAULT] = {"Weapon_Melee.Impact_Cardboard"},
	[MAT_CLIP] = {},
	[MAT_WARPSHIELD] = {},
}

if not CLIENT then return end

-- CW draws the world model at the hand bone itself; the Offset matrix moves it from there.
SWEP.WMPos = Vector(0, 0, 0)
SWEP.WMAng = Vector(0, 0, 0)

-- Rotating about the angle's own axes composes the same way from any starting angle, so TFA's rotation from
-- the hand bone equals this rotation applied in the model's local space.
local function getHandOffsetMatrix(offset)
	local angle = Angle(0, 0, 0)
	angle:RotateAroundAxis(angle:Up(), offset.Ang.Up)
	angle:RotateAroundAxis(angle:Right(), offset.Ang.Right)
	angle:RotateAroundAxis(angle:Forward(), offset.Ang.Forward)

	local scale = offset.Scale or 1
	local matrix = Matrix()
	matrix:SetAngles(angle)
	-- TFA's offset runs along the hand's right axis; local Y points left.
	matrix:SetTranslation(Vector(offset.Pos.Forward, -offset.Pos.Right, offset.Pos.Up))
	matrix:SetScale(Vector(scale, scale, scale))

	return matrix
end

local function applyBoneMods(viewModel, boneMods)
	for name, boneMod in pairs(boneMods) do
		local bone = viewModel:LookupBone(name)
		if not bone then continue end

		if boneMod.scale then
			viewModel:ManipulateBoneScale(bone, boneMod.scale)
		end
		viewModel:ManipulateBonePosition(bone, boneMod.pos)
		viewModel:ManipulateBoneAngles(bone, boneMod.angle)
	end
end

function SWEP:drawViewModel()
	local viewModel = self.CW_VM
	if IsValid(viewModel) and self.boneModsTarget ~= viewModel then
		self.boneModsTarget = viewModel
		applyBoneMods(viewModel, self.ViewModelBoneMods or {})
	end

	baseclass.Get("cw_cotz_melee_base").drawViewModel(self)
end

function SWEP:DrawWorldModel()
	local model = self.WMEnt
	local held = IsValid(self:GetOwner())
	if IsValid(model) and self.handOffsetTarget ~= (held and model) then
		self.handOffsetTarget = held and model
		if held then
			model:EnableMatrix("RenderMultiply", getHandOffsetMatrix(self.Offset))
		else
			model:DisableMatrix("RenderMultiply")
		end
	end

	baseclass.Get("cw_base").DrawWorldModel(self)
end

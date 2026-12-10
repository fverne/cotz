AddCSLuaFile("cotz_gamma/attachment_definitions.lua")
AddCSLuaFile("cotz_zona/attachment_definitions.lua")

local DEFINITIONS = include("cotz_gamma/attachment_definitions.lua")
-- ZONA's own sights (cotz_assets tools/zona_weapons/zona_optic_items.py) register the same way.
for _, definition in ipairs(include("cotz_zona/attachment_definitions.lua")) do
	DEFINITIONS[#DEFINITIONS + 1] = definition
end
local BASE_SCOPE_FOV = 90
local BASE_OPTIC_ZOOM = 15
local BASE_RETICLE = "cw2/reticles/scope_leo"
local REFLEX_RETICLE = "cw2/reticles/aim_reticule"

local function registerOptic(attachment, definition)
	local field = definition.aimField
	attachment.aimPos = {field .. "Pos", field .. "Ang"}
	attachment.isSight = true
	attachment.isCotzGammaOptic = true
	attachment.FOVModifier = BASE_OPTIC_ZOOM
	attachment.statModifiers = {OverallMouseSensMult = -0.05}
	if not CLIENT then return end

	if definition.zoom > 1 then
		local reticle = definition.reticle or BASE_RETICLE
		attachment.lensScope = {
			zoom = definition.zoom,
			simpleZoom = BASE_SCOPE_FOV - BASE_SCOPE_FOV / definition.zoom,
			reticlePath = reticle,
			zoomTextures = {{tex = surface.GetTextureID(reticle), offset = {0, 0}}},
		}
	else
		attachment.reticle = REFLEX_RETICLE
		attachment._reticleSize = 0.4
		attachment.colorType = CustomizableWeaponry.colorableParts.COLOR_TYPE_SIGHT
		attachment.drawReticle = function(weapon)
			weapon:DrawCotzReticleSprite(attachment, weapon[field .. "Pos"], weapon[field .. "Ang"], "dot")
		end
	end
end

for _, definition in ipairs(DEFINITIONS) do
	local attachment = {
		name = definition.id,
		displayName = definition.name,
		displayNameShort = definition.shortName or definition.name,
	}

	if definition.kind == "suppressor" then
		attachment.isSuppressor = true
		attachment.statModifiers = {RecoilMult = -0.15, DamageMult = -0.08}
		attachment.attachFunc = function(weapon)
			weapon.dt.Suppressed = true
		end
		attachment.detachFunc = function(weapon)
			weapon:resetSuppressorStatus()
		end
	elseif definition.kind == "launcher" then
		attachment.isGrenadeLauncher = true
		attachment.projectile = definition.projectile
		attachment.statModifiers = {DrawSpeedMult = -0.2, OverallMouseSensMult = -0.2, RecoilMult = -0.1}
		attachment.attachFunc = function(weapon)
			weapon:AttachCotzLauncher(attachment)
		end
		attachment.detachFunc = function(weapon)
			weapon:DetachCotzLauncher()
		end
	elseif definition.kind == "canted" then
		attachment.cotzCantedDot = definition.dot
		if CLIENT then
			attachment.attachFunc = function(weapon)
				weapon:SetCotzCantedSight(attachment.name)
			end
			attachment.detachFunc = function(weapon)
				weapon:SetCotzCantedSight()
			end
		end
	else
		registerOptic(attachment, definition)
	end

	if CLIENT then
		attachment.displayIcon = surface.GetTextureID(definition.icon)
	end
	CustomizableWeaponry:registerAttachment(attachment)
end

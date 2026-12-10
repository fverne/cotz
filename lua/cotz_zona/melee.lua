-- Shared setup for generated pack melee SWEPs (ZONA: lua/cotz_zona/melee.lua) on cw_cotz_melee_base, as COTZ's
-- cotz_gamma/melee.lua does for GAMMA's. A tap of primary fire plays the "fire" attack; holding it winds up the "stab"
-- attack, held config.charge.hold seconds into its animation.

local HIT_SOUND = "weapons/flaymi/stalker/anomaly/axe/hurt4.wav"
local WORLD_HIT_SOUND = "weapons/flaymi/stalker/anomaly/axe/impact_wpn_large_asphalt2.wav"

local function setAttack(weapon, prefix, attack, heldFor)
	weapon[prefix .. "AttackDamage"] = attack.Damage
	weapon[prefix .. "AttackRange"] = attack.Length
	weapon[prefix .. "AttackImpactTime"] = attack.Delay
	-- Recovery counts from the release, which comes heldFor seconds into a held attack's animation.
	weapon[prefix .. "AttackDelay"] = math.max(attack.duration, attack.Delay) - heldFor
	weapon[prefix .. "AttackHitSounds"] = {HIT_SOUND}
end

return function(weapon, config)
	local soundPath = "cotz/" .. config.pack .. "/" .. config.slug .. "/"
	local soundName = string.upper("cotz_" .. config.pack .. "_" .. config.slug .. "_")
	local modelPath = "models/" .. soundPath

	for field, value in pairs(config.tuning) do
		weapon[field] = value
	end
	weapon.Base = "cw_cotz_melee_base"
	weapon.PrintName = config.name
	weapon.Author = config.author
	weapon.Category = config.category
	weapon.Spawnable = true
	weapon.AdminOnly = true
	if config.pack == "zona" then
		weapon.ViewModel = modelPath .. "c_" .. config.slug .. ".mdl"
		weapon.WorldModel = modelPath .. "w_" .. config.slug .. ".mdl"
	else
		weapon.ViewModel = modelPath .. "view.mdl"
		weapon.WorldModel = modelPath .. "world.mdl"
	end
	weapon.ViewModelFOV = config.fov
	weapon.AimViewModelFOV = config.fov
	weapon.ViewModelFlip = false
	-- The viewmodel animates the GAMMA/Anomaly hand rig, so cotz_gamma_pm swaps in the matching c_hands.
	weapon.CotzGammaHands = true
	weapon.DeployTime = config.deploy
	weapon.HolsterTime = config.holster

	local animations = config.animations
	weapon.Animations = {
		draw = animations.draw,
		holster = animations.holster,
		idle = animations.idle,
		slash_primary = animations.fire,
		slash_secondary = animations.stab,
	}

	weapon.ChargeWindow = config.charge.window
	weapon.ChargeHoldTime = config.charge.hold
	setAttack(weapon, "Primary", config.attacks.primary, 0)
	setAttack(weapon, "Secondary", config.attacks.secondary, config.charge.hold)
	weapon.MiscHitSounds = {WORLD_HIT_SOUND}

	weapon.Sounds = {}
	for _, name in ipairs(config.cues) do
		local cue = soundName .. string.upper(name)
		CustomizableWeaponry:addReloadSound(cue, soundPath .. name .. ".wav")
		weapon.Sounds[name] = {{time = 0, sound = cue}}
	end

	if CLIENT then
		weapon.WM = weapon.WorldModel
		weapon.WMPos = config.holdPos
		weapon.WMAng = config.holdAng
		weapon.ViewModelMovementScale = 0.8
	end
end

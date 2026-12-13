local file = assert(io.open("lua/weapons/cw_base/shared.lua", "r"))
local source = file:read("*a")
file:close()

local now = 100
local inserts = 0
local weapon = {
	ReloadSpeed = 2,
	GlobalDelay = 0,
	HolsterWait = 0,
	HolsterTime = 0.4,
	_activeSequences = {},
	dt = {State = 0, HolsterDelay = 0},
	Animations = {},
	Primary = {Ammo = "test", ClipSize = 2, ClipSize_Orig = 2},
	Owner = {
		SetAnimation = function(owner) owner.stockGesture = true end,
		LookupSequence = function() return 7 end,
		KeyPressed = function(owner) return owner.attackPressed end,
		GetAmmoCount = function(owner) return owner.ammo end,
		SetAmmo = function(owner, amount) owner.ammo = amount end,
	},
	Clip1 = function(self) return self.clip end,
	SetClip1 = function(self, amount) self.clip = amount end,
	GetOwner = function(self) return self.Owner end,
	RefreshInventoryAmmo = function() end,
	SetNextPrimaryFire = function(self, time) self.nextPrimaryFire = time end,
	SetNextSecondaryFire = function(self, time) self.nextSecondaryFire = time end,
	SetReloadGestureStart = function(self, time) self.gestureStart = time end,
	SetReloadGestureEnd = function(self, time) self.gestureEnd = time end,
	SetReloadGestureStage = function(self, stage) self.gestureStage = stage end,
	filterPrediction = function() return true end,
	sendWeaponAnim = function(self, animation) self.animation = animation end,
}
local environment = {
	math = math,
	type = type,
	isstring = function(value) return type(value) == "string" end,
	SWEP = weapon,
	SERVER = true,
	SP = false,
	CW_IDLE = 0,
	CW_HOLSTER_START = 5,
	CW_HOLSTER_END = 6,
	CurTime = function() return now end,
	IsValid = function(entity) return entity ~= nil end,
	IsFirstTimePredicted = function() return true end,
	net = {Start = function() end, Send = function() end},
	CustomizableWeaponry = {callbacks = {processCategory = function() end}},
	hook = {
		Run = function(name)
			assert(name == "ProcessShotgunReload")
			inserts = inserts + 1
		end,
	},
}

local gestureAmmo = assert(source:match("(local SHOTGUN_GESTURE_AMMO = {.-\n})"))
for _, method in ipairs({"SetReloadLock", "PlayReloadGesture", "beginReload", "CancelReload", "Holster"}) do
	local definition = assert(source:match("(function SWEP:" .. method .. "%([^)]*%)\n.-\nend)"))
	assert(load(gestureAmmo .. "\n" .. definition, nil, "t", environment))()
end

local animationsFile = assert(io.open("lua/weapons/cw_base/sh_anims.lua", "r"))
local animationsSource = animationsFile:read("*a")
animationsFile:close()
for _, method in ipairs({"GetLoadedReloadCut", "playAnim"}) do
	local definition = assert(animationsSource:match("(function SWEP:" .. method .. "%([^)]+%)\n.-\nend)"))
	assert(load(definition, nil, "t", environment))()
end

local shotgunReload = assert(source:match("(local function finishShotgunReload.-)\nfunction SWEP:CycleFiremodes"))
local updateReload = assert(load(shotgunReload .. "\nreturn updateShotgunReload", nil, "t", environment))()

weapon.ReloadTime = 2
weapon.ReloadHalt = 2
weapon.ReloadTime_Empty = 4
weapon.ReloadHalt_Empty = 4
weapon.Animations.reload_empty = "empty"
weapon.clip = 0
weapon:beginReload()
assert(weapon.animation == "reload_empty" and weapon.ReloadDelay == 102 and weapon.nextPrimaryFire == 102)
assert(weapon.gestureStart == 100 and weapon.gestureEnd == 102)

weapon.clip = 1
weapon:beginReload()
assert(weapon.animation == "reload" and weapon.ReloadDelay == 101 and weapon.nextPrimaryFire == 101)

weapon.Animations.reload_empty = nil
weapon.clip = 0
weapon:beginReload()
assert(weapon.animation == "reload" and weapon.ReloadDelay == 102)

weapon.Animations.reload = "shared"
weapon.Animations.reload_empty = "shared"
weapon.ReloadChamberCuts = {shared = {from = 0.5, to = 1.5}}
weapon.Sounds = {}
weapon.removeCurSoundTable = function() end
weapon.clip = 1
weapon:beginReload()
assert(weapon.animation == "reload" and weapon.ReloadDelay == 100.5 and weapon.nextPrimaryFire == 100.5)
assert(weapon.gestureEnd == 100.5)
weapon:playAnim("reload")
assert(weapon.ActiveReloadChamberCut == weapon.ReloadChamberCuts.shared)

local modelFile = assert(io.open("lua/weapons/cw_base/cl_model.lua", "r"))
local modelSource = modelFile:read("*a")
modelFile:close()
local advanceDefinition = assert(modelSource:match("(local function advanceReloadChamberCut.-\nend)"))
local advanceCut = assert(load(advanceDefinition .. "\nreturn advanceReloadChamberCut"))()
local vm = {
	cycle = 0.24,
	SequenceDuration = function() return 2 end,
	GetCycle = function(self) return self.cycle end,
	SetCycle = function(self, cycle) self.cycle = cycle end,
	InvalidateBoneCache = function() end,
}
advanceCut(weapon, vm)
assert(vm.cycle == 0.24)
vm.cycle = 0.25
advanceCut(weapon, vm)
assert(vm.cycle == 0.75)
advanceCut(weapon, vm)
assert(vm.cycle == 0.75)

weapon.clip = 0
weapon:beginReload()
assert(weapon.animation == "reload_empty" and weapon.ReloadDelay == 102 and weapon.nextPrimaryFire == 102)
weapon:playAnim("reload_empty")
assert(weapon.ActiveReloadChamberCut == nil)

weapon.ShotgunReload = true
weapon.AlwaysPlayReloadEnd = true
weapon.ReloadStartTime = 0.5
weapon.ReloadStartTime_Empty = 2
weapon.InsertShellTime = 1
weapon.ReloadFinishWait = 0.6
weapon.ReloadFinishWait_Empty = 0.9
weapon.Animations.reload_start_empty = "empty_start"
weapon.Animations.insert_empty = "empty_insert"
weapon.Animations.reload_end_empty = "empty_end"
weapon.clip = 0
weapon.Owner.ammo = 2
weapon:beginReload()
assert(weapon.animation == "reload_start_empty" and weapon.ReloadDelay == 101)
updateReload(weapon, 101.1)
assert(weapon.animation == "insert_empty" and weapon.clip == 0 and weapon.Owner.ammo == 2)
assert(weapon.gestureStart == 101.1 and weapon.gestureEnd == 101.6)
updateReload(weapon, 101.4)
assert(weapon.clip == 0 and inserts == 0)
updateReload(weapon, 101.7)
assert(weapon.clip == 1 and weapon.Owner.ammo == 1)
updateReload(weapon, 102.3)
assert(weapon.animation == "reload_end_empty" and weapon.nextPrimaryFire == 102.75)
assert(weapon.clip == 2 and weapon.Owner.ammo == 0 and inserts == 2)

weapon.clip = 1
weapon.Owner.ammo = 1
weapon:beginReload()
assert(weapon.animation == "reload_start" and weapon.ReloadDelay == 100.25)
updateReload(weapon, 100.3)
assert(weapon.animation == "insert" and weapon.clip == 1)
updateReload(weapon, 100.9)
assert(weapon.animation == "reload_end" and weapon.clip == 2 and weapon.Owner.ammo == 0)

weapon.clip = 0
weapon.Owner.ammo = 1
weapon.ReloadStartLoadsRound_Empty = true
weapon:beginReload()
updateReload(weapon, 100.9)
assert(weapon.clip == 0 and weapon.Owner.ammo == 1)
updateReload(weapon, 101.1)
assert(weapon.animation == "reload_end_empty" and weapon.clip == 1 and weapon.Owner.ammo == 0 and inserts == 4)

weapon.clip = 0
weapon.Owner.ammo = 3
weapon.Chamberable = true
weapon.ReloadStartChambersRound_Empty = true
weapon:beginReload()
updateReload(weapon, 101.1)
assert(not weapon.WasEmpty and weapon.clip == 1 and weapon.Owner.ammo == 2)
assert(weapon.animation == "insert")
updateReload(weapon, 101.7)
assert(weapon.clip == 2)
updateReload(weapon, 102.3)
assert(weapon.animation == "reload_end" and weapon.clip == 3 and weapon.Owner.ammo == 0)

weapon.clip = 1
weapon.Owner.ammo = 2
weapon:beginReload()
updateReload(weapon, 100.3)
weapon.Owner.attackPressed = true
updateReload(weapon, 100.5)
assert(weapon.clip == 1 and weapon.ShotgunReloadState == 2)
weapon.Owner.attackPressed = false
updateReload(weapon, 100.9)
assert(weapon.animation == "reload_end" and weapon.clip == 2 and weapon.Owner.ammo == 1)

weapon.clip = 1
weapon.Owner.ammo = 1
weapon:beginReload()
updateReload(weapon, 100.3)
weapon.Owner.ammo = 0
updateReload(weapon, 100.9)
assert(weapon.animation == "reload_end" and weapon.clip == 1 and weapon.Owner.ammo == 0)

weapon.clip = 0
weapon.Owner.ammo = 3
weapon.ReloadStartLoadsRound_Empty = false
weapon:beginReload()
updateReload(weapon, 101.1)
updateReload(weapon, 101.7)
updateReload(weapon, 102.3)
assert(weapon.animation == "reload_end_empty" and weapon.clip == 2 and weapon.ShotgunReloadState == 1)
updateReload(weapon, 102.8)
assert(weapon.animation == "insert" and weapon.clip == 2)
updateReload(weapon, 103.4)
assert(weapon.animation == "reload_end" and weapon.clip == 3 and weapon.Owner.ammo == 0)

weapon.clip = 0
weapon.Owner.ammo = 3
weapon:beginReload()
updateReload(weapon, 101.1)
updateReload(weapon, 101.7)
updateReload(weapon, 102.3)
weapon.Owner.attackPressed = true
updateReload(weapon, 102.5)
weapon.Owner.attackPressed = false
updateReload(weapon, 102.8)
assert(weapon.animation == "reload_end_empty" and weapon.nextPrimaryFire == 102.75)
assert(weapon.clip == 2 and weapon.Owner.ammo == 1 and weapon.ShotgunReloadState == 0)

-- A switch replaces the reload with the authored holster sequence immediately.
local nextWeapon = {}
weapon.ShotgunReload = false
weapon.Animations.holster = "put_away"
weapon.clip = 1
weapon.Owner.ammo = 2
now = 200
weapon:beginReload()
assert(not weapon:Holster(nextWeapon) and weapon.animation == "holster")
assert(weapon.SwitchWep == nextWeapon and weapon.dt.HolsterDelay == 200.4)
assert(weapon.GlobalDelay == 0 and weapon.ReloadDelay == nil and weapon.gestureEnd == 0)
assert(weapon.clip == 1 and weapon.Owner.ammo == 2)
now = 200.2
assert(not weapon:Holster(nextWeapon))
now = 200.4
assert(weapon:Holster(nextWeapon) and weapon:Holster(nextWeapon))

-- A committed shell survives the switch and an in-progress insert is discarded.
now = 300
weapon.dt.State = environment.CW_IDLE
weapon.ShotgunReload = true
weapon.Primary.ClipSize = weapon.Primary.ClipSize_Orig
weapon.Animations.holster = nil
weapon.clip = 0
weapon:beginReload()
updateReload(weapon, 301.1)
updateReload(weapon, 301.7)
assert(weapon.ReloadStage == "insert" and weapon.clip == 1 and weapon.Owner.ammo == 1)
now = 301.8
assert(weapon:Holster(nextWeapon))
assert(weapon.ReloadStage == nil and weapon.ReloadDelay == nil and weapon.ShotgunReloadState == 0)
assert(weapon.clip == 1 and weapon.Owner.ammo == 1)

-- Other action locks still apply, and a pending launcher load can be interrupted.
weapon.ShotgunReload = false
weapon.GlobalDelay = 304
assert(not weapon:Holster(nextWeapon))
now = 304
weapon:SetReloadLock(306.6)
weapon.m203ReloadAt = 306
assert(weapon:Holster(nextWeapon))
assert(weapon.m203ReloadAt == nil and weapon.GlobalDelay == 0)

-- A shell variant still gets a single insert per credited round, then the empty gun chambers.
now = 400
weapon.Primary.Ammo = "12 Gauge -SG-"
weapon.Primary.ClipSize = 2
weapon.ShotgunReload = true
weapon.Chamberable = false
weapon.Owner.stockGesture = false
weapon.Owner.ammo = 2
weapon.clip = 0
weapon:beginReload()
assert(weapon.gestureStage == "open" and not weapon.Owner.stockGesture)
updateReload(weapon, 401.1)
assert(weapon.gestureStage == "firstInsert" and weapon.clip == 0)
updateReload(weapon, 401.7)
assert(weapon.gestureStage == "insert" and weapon.clip == 1)
updateReload(weapon, 402.3)
assert(weapon.gestureStage == "pump" and weapon.clip == 2 and weapon.gestureEnd == 402.75)

now = 410
weapon.Owner.ammo = 2
weapon.clip = 0
weapon.ReloadStartLoadsRound_Empty = true
weapon:beginReload()
assert(weapon.gestureStage == "openingInsert")
updateReload(weapon, 411.1)
assert(weapon.gestureStage == "insert" and weapon.clip == 1)

now = 420
weapon.Owner.ammo = 1
weapon.clip = 1
weapon:beginReload()
updateReload(weapon, 420.3)
updateReload(weapon, 420.9)
assert(weapon.gestureStage == "close" and weapon.clip == 2)

weapon.Primary.Ammo = "7.62x54MMR"
weapon:beginReload()
assert(weapon.gestureStage == "" and weapon.Owner.stockGesture)

local updateGesture
assert(loadfile("lua/weapons/cw_base/cl_hooks.lua", "t", {
	GESTURE_SLOT_ATTACK_AND_RELOAD = 1,
	ACT_GESTURE_RELOAD_SMG1 = 2,
	hook = {Add = function(event, _, callback)
		if event == "UpdateAnimation" then
			updateGesture = callback
		end
	end},
	IsValid = environment.IsValid,
	CurTime = environment.CurTime,
	Lerp = function(progress, first, last) return first + progress * (last - first) end,
	math = {Clamp = function(value, min, max) return math.max(min, math.min(value, max)) end},
}))()

weapon.GetReloadGestureStart = function(self) return self.gestureStart end
weapon.GetReloadGestureEnd = function(self) return self.gestureEnd end
weapon.GetReloadGestureStage = function(self) return self.gestureStage end
local observer = {
	Alive = function() return true end,
	GetActiveWeapon = function() return weapon end,
	ixAnimModelClass = "citizen_male",
	SelectWeightedSequence = function() return 5 end,
	LookupSequence = function(self, name)
		if name == "reload_shotgun_base_layer" then return 8 end
		return self.lacksShotgunSequence and -1 or 7
	end,
	AddVCDSequenceToGestureSlot = function(self, _, sequence, cycle)
		self.sequence, self.cycle = sequence, cycle
	end,
	SetLayerPlaybackRate = function(_, _, rate) assert(rate == 0) end,
	AnimSetGestureWeight = function(self, _, weight) self.weight = weight end,
	GetLayerSequence = function(self) return self.sequence end,
	AnimSetGestureSequence = function(self, _, sequence) self.sequence = sequence end,
	AnimResetGestureSlot = function(self) self.resetSequence = self.sequence end,
}

weapon.Primary.Ammo = "12 Gauge"
now = 501
weapon:PlayReloadGesture(500, 502, "insert")
updateGesture(observer)
assert(observer.sequence == 7 and observer.cycle == 29.5 / 79)
now = 503
weapon:PlayReloadGesture(502, 504, "close")
updateGesture(observer)
assert(observer.cycle == 42.5 / 79 and observer.weight == 0.5)
weapon:CancelReload()
updateGesture(observer)
assert(observer.cotzReloadGesture == nil and observer.resetSequence == 8)

now = 505
observer.lacksShotgunSequence = true
weapon:PlayReloadGesture(504, 506, "insert")
updateGesture(observer)
assert(observer.sequence == 5 and observer.cycle == 0.5)

-- GAMMA viewmodels lack ACT_VM_DRAW, so the engine's client deploy lock would last the idle loop divided by this.
local deploySpeed = tonumber(source:match("\nSWEP%.m_WeaponDeploySpeed = ([%d.]+)"))
assert(deploySpeed and 26.7 / deploySpeed < 0.05, "the engine deploy lock stays below CW's own deploy timing")

-- A confirmed switch can leave the client with the old holster animation on its custom viewmodel.
for _, method in ipairs({"GetDeployTime", "GetDrawAnimation", "GetDeployReadyTime", "PlayDrawAnimation", "Deploy"}) do
	local definition = assert(source:match("(function SWEP:" .. method .. "%([^)]*%)\n.-\nend)"))
	assert(load(definition, nil, "t", environment))()
end
local recoverDraw = assert(modelSource:match("(function SWEP:RecoverViewModelFromHolster%(%)\n.-\nend)"))
assert(load(recoverDraw, nil, "t", environment))()
environment.SERVER = false
environment.CLIENT = true
environment.UnPredictedCurTime = environment.CurTime
weapon.Owner.EyeAngles = function() return "angles" end
weapon.DeployTime = 0.5
weapon.DrawSpeed = 1
weapon.CW20Weapon = true
weapon.dt.State = environment.CW_IDLE
weapon.Animations.holster = "put_away"
weapon.holsterSound = false
weapon.HolsterWait = 0
weapon.GlobalDelay = 0
local drawCalls = 0
weapon.drawAnimFunc = function(self)
	drawCalls = drawCalls + 1
	self:sendWeaponAnim("draw_variant", self.DrawSpeed)
end
assert(weapon:Holster(weapon) and weapon.dt.State == environment.CW_IDLE and not weapon.viewModelHolstered)
assert(not weapon:Holster(nextWeapon) and weapon.viewModelHolstered)
weapon:RecoverViewModelFromHolster()
assert(drawCalls == 0 and weapon.animation == "holster")

local startCommand
assert(loadfile("lua/weapons/cw_base/sh_move.lua", "t", {
	debug = {getregistry = function() return {Player = {GetActiveWeapon = function() return weapon end}} end},
	hook = {Add = function(event, _, callback)
		if event == "StartCommand" then
			startCommand = callback
		end
	end},
	IsValid = environment.IsValid,
	CW_HOLSTER_START = environment.CW_HOLSTER_START,
}))()
local command = {SelectWeapon = function(self, target) self.target = target end}
startCommand(weapon.Owner, command)
assert(command.target == nextWeapon)

-- Apply the server's state without a predicted client Deploy and retain the stale client target.
weapon.dt.State = environment.CW_IDLE
command.target = nil
startCommand(weapon.Owner, command)
assert(command.target == nil)
weapon:RecoverViewModelFromHolster()
weapon:RecoverViewModelFromHolster()
assert(drawCalls == 1 and weapon.animation == "draw_variant" and not weapon.viewModelHolstered)
assert(weapon.drawEndsAt == now + 0.5 and weapon.lastEyeAngle == "angles")

weapon.viewModelHolstered = true
weapon:Deploy()
weapon:RecoverViewModelFromHolster()
assert(drawCalls == 2, "a predicted Deploy plays the draw once")

environment.IsFirstTimePredicted = function() return false end
weapon.viewModelHolstered = true
weapon:Deploy()
assert(drawCalls == 2 and weapon.viewModelHolstered)
weapon:RecoverViewModelFromHolster()
assert(drawCalls == 3, "a replayed Deploy still recovers the holstered viewmodel")

environment.IsFirstTimePredicted = function() return true end
weapon.DeployTime = 1
weapon.DeployReadyTime = 0.5
weapon.DrawSpeed = 2
weapon:Deploy()
assert(weapon.nextPrimaryFire == now + 0.25 and weapon.nextSecondaryFire == now + 0.25)
assert(weapon.ReloadWait == now + 0.25 and weapon.HolsterWait == now + 0.25)
assert(weapon.drawEndsAt == now + 0.5, "a ready time leaves the full draw animation running")

weapon.DrawSpeed = 1
weapon.DeployReadyTime = nil
weapon.DeployTime_Empty = 0.75
weapon.clip = 0
weapon:Deploy()
assert(weapon.ReloadWait == now + 0.75 and weapon.drawEndsAt == now + 0.75)
weapon.clip = 1
weapon:Deploy()
assert(weapon.ReloadWait == now + 1 and weapon.drawEndsAt == now + 1)

weapon.drawAnimFunc = nil
weapon.Animations.draw = "draw_loaded_sequence"
weapon.Animations.draw_empty = "draw_empty_sequence"
weapon.DeployReadyTimes = {draw_loaded_sequence = 0.6, draw_empty_sequence = 0.4}
function weapon:GetDrawAnimation()
	return self:Clip1() == 0 and "draw_empty" or "draw"
end
weapon:Deploy()
assert(weapon.animation == "draw" and weapon.nextPrimaryFire == now + 0.6)
weapon.clip = 0
weapon:Deploy()
assert(weapon.animation == "draw_empty" and weapon.nextPrimaryFire == now + 0.4)
assert(weapon.ReloadWait == now + 0.4 and weapon.drawEndsAt == now + 0.75)

local playerFile = assert(io.open("gamemodes/ix_cotz/schema/meta/sv_player.lua", "r"))
local playerSource = playerFile:read("*a")
playerFile:close()
local schemaFile = assert(io.open("gamemodes/ix_cotz/schema/sh_hooks.lua", "r"))
local schemaSource = schemaFile:read("*a")
schemaFile:close()

local raiseTimer
local player = {
	vars = {keepraised = true},
	SteamID64 = function() return "player" end,
	GetNetVar = function(self, key) return self.vars[key] end,
	SetNetVar = function(self, key, value) self.vars[key] = value end,
	IsRestricted = function() return false end,
}
local playerEnvironment = {
	playerMeta = player,
	Schema = {},
	IsValid = environment.IsValid,
	timer = {
		Create = function(_, delay) raiseTimer = delay end,
		Remove = function() raiseTimer = nil end,
	},
}
local setRaised = assert(playerSource:match("(function playerMeta:SetWepRaised%b().-\nend)"))
assert(load(setRaised:gsub("!", "not "), nil, "t", playerEnvironment))()
local switchRaised = assert(schemaSource:match("(local function getSwitchRaiseDelay.-\nend)\n\nfunction Schema:PlayerSwitchWeapon"))
assert(load(switchRaised, nil, "t", playerEnvironment))()

player:SetWepRaised(true, weapon)
assert(raiseTimer == 1, "an ordinary raise still uses Helix's delay")
playerEnvironment.Schema:PlayerWeaponChanged(player, weapon)
assert(raiseTimer == nil and player.vars.canShoot, "a raised CW switch hands timing to Deploy")
playerEnvironment.Schema:PlayerWeaponChanged(player, {})
assert(raiseTimer == 1, "other weapons still use Helix's delay")

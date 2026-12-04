local played
CW_AIMING = 2
CLIENT = true
table.Copy = function(values)
	local result = {}
	for key, value in pairs(values) do
		result[key] = value
	end
	return result
end
baseclass = {
	Get = function(name)
		assert(name == "cw_base")
		return {playAnim = function(_, sequence) played = sequence end}
	end,
}

local applyAction = dofile("lua/cotz_gamma/actions.lua")
local weapon = {
	clip = 1,
	dt = {State = CW_AIMING},
	CW_VM = {},
	Clip1 = function(self) return self.clip end,
	sendWeaponAnim = function(_, sequence) played = sequence end,
}
local animations = {
	idle = "idle",
	idle_aim = "idle_aim",
	idle_one = "hip_with_one_shell",
	idle_aim_one = "aim_with_one_shell",
	draw_empty = "draw_empty",
	draw_one = "draw_one",
	fire = "fire",
	fire_aim = "fire_aim",
	fire_last = "fire_last",
}
applyAction(weapon, {action = "break", animations = animations})
assert(not weapon.Chamberable)
assert(weapon.Animations ~= animations)
assert(weapon:GetDrawAnimation() == "draw_one")

weapon:playAnim("idle")
assert(played == "idle_one")
weapon:playAnim("idle", 1, 0, {})
assert(played == "idle")
weapon:fireAnimFunc()
assert(played == "fire_last")
weapon.clip = 2
assert(weapon:GetDrawAnimation() == "draw")
weapon:fireAnimFunc()
assert(played == "fire_aim")
weapon.clip = 0
assert(weapon:GetDrawAnimation() == "draw_empty")
weapon:playAnim("draw")
assert(played == "draw_empty")

local viewModel = {
	sequence = "hip_with_one_shell",
	GetSequence = function() return 0 end,
	GetSequenceName = function(self) return self.sequence end,
	ResetSequence = function(self, sequence) self.sequence = sequence end,
	SetPlaybackRate = function(self, rate) self.rate = rate end,
}
weapon.clip = 1
weapon:suppressIdleSwayWhileAiming(viewModel)
assert(viewModel.sequence == "aim_with_one_shell" and viewModel.rate == 0)
weapon.dt.State = 0
weapon:suppressIdleSwayWhileAiming(viewModel)
assert(viewModel.sequence == "hip_with_one_shell" and viewModel.rate == 1)

local tube = {Chamberable = true}
applyAction(tube, {
	action = "tube",
	animations = animations,
	startLoadsRound = true,
	timings = {reload_start = 1, reload_start_empty = 2, insert = 3, reload_end = 4, reload_end_empty = 5},
})
assert(tube.ShotgunReload and tube.AlwaysPlayReloadEnd)
assert(tube.ReloadStartTime == 1 and tube.ReloadStartTime_Empty == 2 and tube.InsertShellTime == 3)
assert(tube.ReloadFinishWait == 4 and tube.ReloadFinishWait_Empty == 5)
assert(tube.ReloadStartLoadsRound_Empty and tube.ReloadStartChambersRound_Empty)

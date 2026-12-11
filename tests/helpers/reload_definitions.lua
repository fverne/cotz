-- Export the resolved reload fields of template-backed SWEPs for the catalogue spec.
local loadWeapon = dofile("tests/helpers/cw_weapons.lua")
local fields = {
	"ViewModel", "ShotgunReload", "ReloadSpeed", "ReloadTime", "ReloadTime_Empty", "ReloadHalt", "ReloadHalt_Empty",
	"ReloadStartTime", "ReloadStartTime_Empty", "InsertShellTime", "ReloadFinishWait", "ReloadFinishWait_Empty",
}
for _, class in ipairs(arg) do
	local weapon = loadWeapon(class)
	for _, field in ipairs(fields) do
		local value = weapon[field]
		if value ~= nil then io.write(class, "\t", field, "\t", tostring(value), "\n") end
	end
	local sequences = {}
	for action, sequence in pairs(weapon.Animations or {}) do
		if type(sequence) == "string" then
			sequences[#sequences + 1] = string.format("[%q] = %q", action, sequence)
		end
	end
	io.write(class, "\tAnimations\t", table.concat(sequences, ", "), "\n")
	for _, action in ipairs({"reload", "reload_empty"}) do
		local cues = weapon.Sounds and weapon.Sounds[action]
		if cues and cues[1] and type(cues[1].sound) == "string" then
			io.write(class, "\t", action, "_cue\t", cues[1].sound, "\n")
		end
	end
end

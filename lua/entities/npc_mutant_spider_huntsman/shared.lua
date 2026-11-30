ENT.Base = "stalker_ai"
ENT.Type = "ai"

ENT.PrintName = "Huntsman Spider"
ENT.Author = "gumlefar"
ENT.Contact = ""
ENT.Information = "Climbing spider ported from the Workshop addon \"accurate spider [drgbase]\" (3835764145)."
ENT.Category = "S.T.A.L.K.E.R RP"

ENT.Spawnable = false
ENT.AdminOnly = false

local LEG_ROOTS = {
	"Bone_L", "Bone_R", "Bone.004_L", "Bone.004_R",
	"Bone.003_L", "Bone.003_R", "Bone.002_L", "Bone.002_R",
}
local LEG_SEGMENTS = 6

local chains = {}
for index, root in ipairs(LEG_ROOTS) do
	local bones = {root}
	for segment = 1, LEG_SEGMENTS do
		bones[#bones + 1] = string.format("%s.%03d", root, segment)
	end
	chains[index] = {bones = bones, branch = root .. ".007"}
end

ENT.ProceduralLegs = {
	chains = chains,
	fullSpeed = 230,
	-- Where the front pair reaches while attacking: forward, half spread and height from the origin.
	reachOffset = Vector(46, 16, 30),
	stepSounds = {
		"npc/antlion/foot1.wav", "npc/antlion/foot2.wav", "npc/antlion/foot3.wav", "npc/antlion/foot4.wav",
	},
}

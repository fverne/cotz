ITEM.name = "\"Shiv\""
ITEM.description = "\"Shiv\", chambered for 7.62x54MMR."
ITEM.longdesc = "An even more makeshift version of the Mosin Obrez, \"Shiv\" was given the name by an unknown Stalker who was an avid hunter and survivalist.\nWord has it that this man roamed around Darkscape, scraping by on what he had in his surroundings such as mutant hides, meats and furs.\nIt appears he left his prized rifle behind in the derailed train car in Darkscape where he resided. Nobody knows if Shiv was left with intent, for him to return to his favorite hunting spot;\nor merely dropped in a fatal fight."
ITEM.model = "models/cotz/zona/shiv/w_shiv.mdl"
ITEM.class = "cw_obrezmalfunction"
ITEM.weaponCategory = "primary"
ITEM.price = 7350
ITEM.width = 3
ITEM.height = 1

ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.bulletweight = 0.022
ITEM.unloadedweight = 2.4




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(21.47835, -203.95014, 3.02827),
	ang = Angle(0, 90, 0),
	fov = 12.105,
}


ITEM.pacData = {
[1] = {
	["children"] = {
		[1] = {
			["children"] = {
				[1] = {
					["children"] = {
					},
					["self"] = {
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/shiv/w_shiv.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(25.852, -4.912, 0.519),
						["UniqueID"] = "1389560222",
						["Bone"] = "spine 2",
						["Name"] = "shiv",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "634663176",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_obrezmalfunction@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3168624818",
	},
},
}
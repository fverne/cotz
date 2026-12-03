ITEM.name = "IMI Uzi Custom"
ITEM.description= "A submachinegun with a folded stock. Fires .50 AE."
ITEM.longdesc = "The Uzi is a name that many know of, remaining one of the most known guns after the AK47 with ten million built.\nThe weapon still remains somewhat rare in the Zone compared to weapons like the MP5 and Mac-11.\nIt was designed in the late 1940's by the Israeli Major Uziel Gal and has been in service since the 1950s.\nIts compact automatic action suits short engagements.\nThis specially zone-modified has been rigged to fire .50 Action Express, purpose-made for taking out the toughest beasts in the zone."
ITEM.model = "models/cotz/gamma/world/w_uzi.mdl"
ITEM.exRender = true
ITEM.class = "cw_uzi50ae"
ITEM.weaponCategory = "primary"
ITEM.width = 3
ITEM.price = 95000
ITEM.height = 2

ITEM.bulletweight = 0.028
ITEM.unloadedweight = 3.5




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.24711, -263.72846, 0.84645),
	ang = Angle(0, 90, 0),
	fov = 5.435,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_uzi.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.013, -5.827, -3.366),
						["UniqueID"] = "1155747770",
						["Bone"] = "spine 2",
						["Name"] = "uzi",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "870612780",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_uzi50ae@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2867670678",
	},
},
}

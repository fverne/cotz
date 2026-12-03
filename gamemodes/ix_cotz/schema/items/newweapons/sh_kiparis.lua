ITEM.name = "OTs-02 Kiparis"
ITEM.description= "A submachinegun with a folded stock. Fires 9x18mm."
ITEM.longdesc = "A russian submachinegun, the OTS-02 is a blowback-operated weapon of a conventional design chambered in 9×18mm Makarov."
ITEM.model = "models/cotz/gamma/world/w_kiparis.mdl"
ITEM.exRender = true
ITEM.class = "cw_kiparis"
ITEM.weaponCategory = "primary"
ITEM.price = 6300
ITEM.width = 3
ITEM.height = 1

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 1.6




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.82625, -204.09564, 0.05114),
	ang = Angle(0, 90, 0),
	fov = 7.8,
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
						["Model"] = "models/cotz/gamma/world/w_kiparis.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.787, -4.879, -4.293),
						["UniqueID"] = "1218482025",
						["Bone"] = "spine 2",
						["Name"] = "kiparis",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1067958271",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_kiparis@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2796482117",
	},
},
}

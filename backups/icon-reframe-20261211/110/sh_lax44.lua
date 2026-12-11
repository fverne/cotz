ITEM.name = "Winchester 1873 (.44 Magnum)"
ITEM.description = "A lever-action rifle chambered for .44 Magnum."
ITEM.longdesc = "The lever closes a toggle-link action whose tube magazine is loaded through a gate in the receiver."
ITEM.model = "models/cotz/gamma/world/w_winchester1873.mdl"
ITEM.class = "cw_lax44"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.price = 26500
ITEM.width = 6
ITEM.height = 1
ITEM.canAttach = false

ITEM.bulletweight = 0.019
ITEM.unloadedweight = 3.45




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(8.17117, -218.87081, -0.38787),
	ang = Angle(0, 90, 0),
	fov = 12.854,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_winchester1873.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.006, -5.229, -4.34),
						["UniqueID"] = "2745122002",
						["Bone"] = "spine 2",
						["Name"] = "winchester1873",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3218724012",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_lax44@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4528541390",
	},
},
}

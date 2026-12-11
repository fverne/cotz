ITEM.name = "VSSK 'Vykhlop'"
ITEM.description= "A special forces silent sniper rifle. Fires 12.7x55mm."
ITEM.longdesc = "The VSSK is a Russian bullpup, straight-pull bolt-action, magazine-fed sniper rifle chambered for the 12.7x55mm STs-130 subsonic round. It is also known as the VKS. The 12.7×55mm VKS silenced sniper rifle is intended for special operations that require silent firing and penetration much superior to that provided by 9×39mm VSS silenced sniper rifle. Typical targets for the VKS are combatants in heavy body armor or behind cover. The weapon uses an integral suppressor."
ITEM.model = "models/cotz/gamma/world/w_vssk.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_vssk"
ITEM.weaponCategory = "primary"
ITEM.width = 7
ITEM.price = 95000
ITEM.height = 2


ITEM.bulletweight = 0.044
ITEM.unloadedweight = 7.0

function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(6.63766, -204.27857, 1.69251),
	ang = Angle(0, 90, 0),
	fov = 13.788,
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
						["Model"] = "models/cotz/gamma/world/w_vssk.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.322, -4.868, -2.21),
						["UniqueID"] = "2912819645",
						["Bone"] = "spine 2",
						["Name"] = "vssk",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3667470635",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vssk@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1133541521",
	},
},
}

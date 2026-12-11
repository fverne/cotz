ITEM.name = "SR-2 Veresk"
ITEM.description= "A russian submachinegun that fires an uncommon cartridge. Fires 9x21mm."
ITEM.longdesc = "The SR-2 'Veresk' is a Russian submachine gun designed to fire the 9x21mm Gyurza pistol cartridge. This weapon and its round were created as a compact weapon capable of engaging enemies wearing Russian class-II body armor (able to stop ordinary pistol bullets, such as 9x19mm Parabellum and 7.62x25mm Tokarev), and soft-skinned vehicles, at distances up to 200 metres."
ITEM.model = "models/cotz/gamma/world/w_sr2_veresk.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_sr2_veresk"
ITEM.weaponCategory = "primary"
ITEM.width = 3
ITEM.price = 18000
ITEM.height = 2

ITEM.bulletweight = 0.010555556
ITEM.unloadedweight = 3.5




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(-3.08947, -246.57366, 0.29175),
	ang = Angle(0, 90, 0),
	fov = 6.447,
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
						["Model"] = "models/cotz/gamma/world/w_sr2_veresk.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(1.729, -5.34, -4.322),
						["UniqueID"] = "2650397246",
						["Bone"] = "spine 2",
						["Name"] = "sr2_veresk",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3942574760",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sr2_veresk@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1945615122",
	},
},
}

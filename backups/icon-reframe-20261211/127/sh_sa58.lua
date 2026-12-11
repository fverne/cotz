ITEM.name = "SA-58 OSW"
ITEM.description = "A short selective-fire battle rifle chambered for 7.62x51mm."
ITEM.longdesc = "A assault-carbine variant of the paratrooper model FAL able to use any metric-measurement FAL magazines. Notable changes are the side-folding polymer stock and shorter barrel. While civilians are limited to semi-automatic, military and law enforcement variants are equipped with a full-auto option."
ITEM.model = "models/cotz/gamma/world/w_fal_sa58_osw.mdl"
ITEM.class = "cw_cotz_gamma_fal_sa58_osw"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.price = 36000
ITEM.width = 6
ITEM.height = 2

ITEM.bulletweight = 0.025333333
ITEM.unloadedweight = 4.45




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(4.31441, -196.90109, 0.45232),
	ang = Angle(0, 90, 0),
	fov = 14.221,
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
						["Model"] = "models/cotz/gamma/world/w_fal_sa58_osw.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.086, -5.859, -3.918),
						["UniqueID"] = "2112406396",
						["Bone"] = "spine 2",
						["Name"] = "fal_sa58_osw",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3927001858",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fal_sa58_osw@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5162375520",
	},
},
}

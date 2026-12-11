ITEM.name = "SA-58 AUS"
ITEM.description = "A selective-fire battle rifle chambered for 7.62x51mm."
ITEM.longdesc = "A assault-carbine variant of the paratrooper model FAL able to use any metric-measurement FAL magazines. Notable changes are the 21 inch barrel, Austrian foregrip and Nylon furniture. While civilians are limited to semi-automatic, military and law enforcement variants are equipped with a full-auto option."
ITEM.model = "models/cotz/zona/fal_aus/w_fal_aus.mdl"
ITEM.class = "cw_cotz_zona_fal_aus"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.width = 6
ITEM.price = 34250
ITEM.height = 2

ITEM.bulletweight = 0.025333333
ITEM.unloadedweight = 4.38




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(5.93896, -204.40645, 0.50844),
	ang = Angle(0, 90, 0),
	fov = 12.883,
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
						["Model"] = "models/cotz/zona/fal_aus/w_fal_aus.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.682, -4.707, -3.707),
						["UniqueID"] = "1006123073",
						["Bone"] = "spine 2",
						["Name"] = "fal_aus",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4966113343",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fal_aus@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4121109085",
	},
},
}

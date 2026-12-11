local AMMO_CATEGORIES = {
	["5.56x45MM"] = "5.56x45mm",
	["9x19MM"] = "9x19mm",
	["5.45x39MM"] = "5.45x39mm",
	["7.62x39MM"] = "7.62x39mm",
	["7.62x51MM"] = "7.62x51mm",
	[".45 ACP"] = ".45 ACP",
	["12 Gauge"] = "12 Gauge",
	["12 Gauge -SG-"] = "12 Gauge",
	["9x18MM"] = "9x18mm",
	["7.62x54MMR"] = "7.62x54mmR",
	["9x39MM"] = "9x39mm",
	["7.62x25MM"] = "7.62x25mm",
	["23x75MM"] = "23x75mm",
	["9x21MM"] = "9x21mm",
	["20x70MM"] = "20 Gauge",
	[".357 Magnum"] = ".357 Magnum",
	["12.7x55mm"] = "12.7x55mm",
	["12.7x99MM"] = "12.7x99mm",
	["5.7x28MM"] = "5.7x28mm",
	["7.92x33MM"] = "7.92x33mm",
	[".338 Lapua"] = ".338 Lapua",
	["Gauss Battery"] = "Gauss",
	["OG-7B Rocket"] = "Rockets",
}

return function(ammo, category)
	return (category or "GAMMA Weapons") .. " (" .. (AMMO_CATEGORIES[ammo] or ammo) .. ")"
end

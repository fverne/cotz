ix.itemProperties = ix.itemProperties or {}

local PROPERTY_COLOR = Color(200, 205, 185)
local PROTECTION_VALUE_GAP = 4
local ICON_ROOT = "cotz/gamma_icons/"

-- This library loads before the schema's ix.util.GetMaterial override, so Helix's version would create these
-- with point sampling. The 19px icons are drawn at text height, where point sampling drops their frame edges.
local function icon(name, color, variants)
	return {material = Material(ICON_ROOT .. name .. ".png", "smooth mips"), color = color, variants = variants}
end

-- Greyscale property icons keyed by row ID or a row's icon key, tinted per reading. Rows without an entry keep
-- the bullet. Variants recolour one icon by a row's variant, such as the weapon's fastest fire mode.
local ICONS = {
	weight = icon("weight", ix.cotzIcons.palette.teal),
	carry = icon("open", ix.cotzIcons.palette.steel),
	nutrition = icon("eat", ix.cotzIcons.palette.teal),
	hydration = icon("drink", ix.cotzIcons.palette.water),
	alcohol = icon("bottle", ix.cotzIcons.palette.teal),
	clotting = icon("drink", ix.cotzIcons.palette.blood),
	clottingDuration = icon("time", ix.cotzIcons.palette.parchment),
	application = icon("time", ix.cotzIcons.palette.parchment),
	cooldown = icon("time", ix.cotzIcons.palette.parchment),
	healing = icon("heal", ix.cotzIcons.palette.health),
	cartridge = icon("cartridge", ix.cotzIcons.palette.teal),
	magazine = icon("magazine", ix.cotzIcons.palette.teal),
	fireRate = icon("fire_rate", ix.cotzIcons.palette.teal, {
		auto = ix.cotzIcons.palette.blood,
		burst = ix.cotzIcons.palette.thermal,
		semi = ix.cotzIcons.palette.gold,
		pump = ix.cotzIcons.palette.stamina,
		["break"] = ix.cotzIcons.palette.teal,
		bolt = ix.cotzIcons.palette.water,
	}),
	cleanliness = icon("rechamber", ix.cotzIcons.palette.teal),
	durability = icon("repair", ix.cotzIcons.palette.teal),
	sharpnessCondition = icon("repair", ix.cotzIcons.palette.teal),
	sharpness = icon("repair", ix.cotzIcons.palette.teal),
	sharpnessLimit = icon("repair", ix.cotzIcons.palette.teal),
	installedAttachments = icon("customize", ix.cotzIcons.palette.teal),
	attachments = icon("customize", ix.cotzIcons.palette.teal),
	filter = icon("tgasmask", ix.cotzIcons.palette.steel),

	["protection/ballistics"] = icon("armor", ix.cotzIcons.palette.silver),
	["protection/rupture"] = icon("bleeding", ix.cotzIcons.palette.blood),
	["protection/thermal"] = icon("thermal", ix.cotzIcons.palette.thermal),
	["protection/electrical"] = icon("electric", ix.cotzIcons.palette.electric),
	["protection/chemical"] = icon("chemical", ix.cotzIcons.palette.chemical),
	["protection/impact"] = icon("impact", ix.cotzIcons.palette.impact),
	["protection/psychic"] = icon("psi_protection", ix.cotzIcons.palette.psychic),
	["protection/radiation"] = icon("radiation_protection", ix.cotzIcons.palette.radiation),

	["effect/healing"] = icon("heal", ix.cotzIcons.palette.health),
	["effect/stamina"] = icon("stamina", ix.cotzIcons.palette.stamina),
	["effect/radiationRemoval"] = icon("radiation_protection", ix.cotzIcons.palette.radiation),
	["effect/radiationExposure"] = icon("radiation", ix.cotzIcons.palette.radiation),
	["effect/psychicRecovery"] = icon("psi_protection", ix.cotzIcons.palette.psychic),
	["effect/psychicDamage"] = icon("psi", ix.cotzIcons.palette.psychic),
	["effect/movement"] = icon("movement", ix.cotzIcons.palette.stamina),
	["effect/movementImpairment"] = icon("movement", ix.cotzIcons.palette.blood),
}

-- Returns {material, color, variants} for a property icon key, or nil when the reading uses a bullet.
function ix.itemProperties.GetIcon(iconKey)
	return ICONS[iconKey]
end

-- iconKey defaults to the row ID; variant selects an alternative tint from the icon's variants.
function ix.itemProperties.AddRow(tooltip, id, text, iconKey, variant)
	local rowID = "cotz/property/" .. id
	local definition = ICONS[iconKey or id]
	if not definition then
		return ix.util.PropertyDesc(tooltip, text, PROPERTY_COLOR, rowID)
	end

	local color = definition.variants and definition.variants[variant] or definition.color

	return ix.util.PropertyDesc2(tooltip, text, color, definition.material, rowID)
end

-- Protection values keep the legacy colour scale: red for none through blue for full resistance.
function ix.itemProperties.AddProtectionRow(tooltip, protection)
	local row = ix.itemProperties.AddRow(tooltip, protection.id, protection.label)
	if not row.protectionValue then
		row.protectionValue = row:Add("DLabel")
		row.protectionValue:SetFont("ixSmallFont")
	end

	row.cotzDetail = true
	local valueLabel = row.protectionValue
	valueLabel:SetText(protection.valueText)
	valueLabel:SetTextColor(ix.util.GetColorFromValue(protection.value, 0, 1))
	valueLabel:SizeToContents()
	valueLabel:MoveRightOf(row.propertyLabel, PROTECTION_VALUE_GAP)
	row:SetWide(row:GetWide() + PROTECTION_VALUE_GAP + valueLabel:GetWide())
	tooltip:SizeToContents()

	return row
end

function ix.itemProperties.PopulateProtection(tooltip, item)
	if item.entity then return end

	local rows = ix.itemProperties.GetProtection(item)
	if #rows == 0 then return end

	for _, row in ipairs(rows) do ix.itemProperties.AddProtectionRow(tooltip, row) end
end

function ix.itemProperties.Populate(tooltip, item)
	if tooltip.cotzPropertiesPopulated then return end
	tooltip.cotzPropertiesPopulated = true
	if item.entity then
		for _, row in ipairs(ix.itemProperties.GetHideRows(item)) do
			ix.itemProperties.AddRow(tooltip, row.id, row.text)
		end
		local weight = item.GetWeight and item:GetWeight()
		if weight then
			local text = "Weight: " .. ix.weight.WeightString(weight, ix.option.Get("imperial", false))
			ix.itemProperties.AddRow(tooltip, "weight", text)
		end

		return
	end
	for _, row in ipairs(ix.itemProperties.GetRows(item)) do
		local panel = ix.itemProperties.AddRow(tooltip, row.id, row.text, row.icon, row.variant)
		if row.detail then panel.cotzDetail = true end
	end
	ix.itemProperties.PopulateProtection(tooltip, item)
end

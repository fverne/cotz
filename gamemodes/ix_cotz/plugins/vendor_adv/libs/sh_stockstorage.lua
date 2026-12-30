ix.vendorStock = ix.vendorStock or {}

-- A full shelf has no refill timer or partial credit, so its maximum describes it completely.
function ix.vendorStock.GetSavedStock(stock)
	local result = {}
	for contact, rows in pairs(stock) do
		result[contact] = {}
		for uniqueID, line in pairs(rows) do
			if line.maximum and (line.count or line.maximum) == line.maximum then
				result[contact][uniqueID] = {maximum = line.maximum}
			else
				result[contact][uniqueID] = {
					count = line.count, maximum = line.maximum, updated = line.updated,
					fraction = line.fraction ~= 0 and line.fraction or nil,
				}
			end
		end
	end

	return result
end

for _, key in ipairs({"vendorStock", "vendorRestockClaims"}) do
	ix.char.RegisterVar(key, {
		field = key,
		fieldType = "cotzMediumText",
		default = {},
		bNoNetworking = true,
		bNoDisplay = true,
		GetSaveData = key == "vendorStock" and ix.vendorStock.GetSavedStock or nil,
	})
end

-- Admin diagnostics for mutants that vanish for one client: prints the nearest mutant's client-side render state.

local function isBad(value)
	return value ~= value or value == math.huge or value == -math.huge
end

local function formatVector(vector)
	if not vector then return "nil" end

	local text = string.format("(%.1f %.1f %.1f)", vector.x, vector.y, vector.z)
	if isBad(vector.x) or isBad(vector.y) or isBad(vector.z) then text = text .. " <NaN/inf>" end

	return text
end

local function findNearestMutant()
	local origin = LocalPlayer():GetPos()
	local nearest, nearestDistance = nil, math.huge
	for _, entity in ipairs(ents.GetAll()) do
		if entity:GetClass():sub(1, 11) == "npc_mutant_" then
			local distance = entity:GetPos():DistToSqr(origin)
			if distance < nearestDistance then nearest, nearestDistance = entity, distance end
		end
	end

	return nearest, math.sqrt(nearestDistance)
end

concommand.Add("cotz_debug_vanish", function(client)
	if not IsValid(client) or not client:IsAdmin() then
		print("[vanish] admin only")
		return
	end

	local entity, distance = findNearestMutant()
	if not IsValid(entity) then
		print("[vanish] no npc_mutant_* entity known to this client (dormant entities still count)")
		return
	end

	local renderMins, renderMaxs = entity:GetRenderBounds()
	local badBones = 0
	for bone = 0, entity:GetBoneCount() - 1 do
		local matrix = entity:GetBoneMatrix(bone)
		local position = matrix and matrix:GetTranslation()
		if position and (isBad(position.x) or isBad(position.y) or isBad(position.z)) then badBones = badBones + 1 end
	end
	local rootMatrix = entity:GetBoneMatrix(0)

	print(string.format("[vanish] %s  model=%s  dist=%.0f", tostring(entity), entity:GetModel(), distance))
	print("  dormant", entity:IsDormant(), " nodraw", entity:GetNoDraw(), " EF_NODRAW", entity:IsEffectActive(EF_NODRAW))
	print("  alpha", entity:GetColor().a, " rendermode", entity:GetRenderMode(), " rendergroup", entity:GetRenderGroup(),
		" material", "'" .. entity:GetMaterial() .. "'")
	print("  pos", formatVector(entity:GetPos()), " netpos", formatVector(entity:GetNetworkOrigin()))
	print("  renderpos", formatVector(entity:GetRenderOrigin()), " angles", tostring(entity:GetAngles()))
	print("  renderbounds", formatVector(renderMins), formatVector(renderMaxs))
	print("  bone0", formatVector(rootMatrix and rootMatrix:GetTranslation()), " bad bones", badBones, "/", entity:GetBoneCount())
	print("  seq", entity:GetSequence(), entity:GetSequenceName(entity:GetSequence()), " cycle", entity:GetCycle())
end)

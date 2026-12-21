local PLUGIN = PLUGIN
PLUGIN.name = "Suits"
PLUGIN.author = "Subleader and Alexgrist and verne (Outfit base used)"
PLUGIN.desc = "Compatible with bad air and localized damage, plus it adds damage resistance"

ix.util.Include("cl_plugin.lua")
ix.util.Include("sh_resistances.lua")
ix.util.Include("sh_durability.lua")
ix.util.Include("sh_filters.lua")
ix.util.Include("sv_filters.lua")
ix.util.Include("sv_meleeperk.lua")
ix.util.Include("sv_migration.lua")

ix.config.Add("disablePVP", true, "If true, disables player versus player damage.", nil, {
	category = "pvp",
})

-- Whether one player may hurt another: always themselves, otherwise only both in the arena or with PVP enabled.
function ix.suits.CanPlayerHarmPlayer(attacker, target)
	if attacker == target then return true end
	if attacker:GetLocalVar("inArena", false) and target:GetLocalVar("inArena", false) then return true end

	return not ix.config.Get("disablePVP", true)
end

function PLUGIN:EntityTakeDamage(target, dmginfo)
	if hook.Run("ShouldBlockSafeZoneDamage", target, dmginfo) then
		dmginfo:SetDamage(0)

		return true
	end
	if target:IsPlayer() and not target:Alive() then return end
	-- Players still in the character menu count as alive and can be hit by world damage such as weather.
	if target:IsPlayer() and not target:GetCharacter() then return end
	--disable pvp
	local attacker = dmginfo:GetAttacker()
	if target:IsPlayer() and attacker:IsPlayer() and (target ~= attacker) then
		if attacker:GetLocalVar("inArena", false) and target:GetLocalVar("inArena", false) then
			hook.Run("CotzArtifactAbsorbDamage", target, dmginfo)

			return
		end

		-- ScalePlayerDamage only blocks traced hits; melee such as knives arrives here directly.
		if not ix.suits.CanPlayerHarmPlayer(attacker, target) then
			dmginfo:SetDamage(0)

			return true
		end
	end

	-- Before the target's own protection, so the bonus raises the attack rather than bypassing armor.
	if SERVER then self:ApplyMeleePerk(target, dmginfo) end

	local incomingDamage = dmginfo:GetDamage()
	local suit = target:IsPlayer() and target:getEquippedBodyArmor()
	local suitWear = 0

	-- Bullet resistance
	if target:IsPlayer() and dmginfo:IsDamageType(DMG_BULLET) then
		local damage = dmginfo:GetDamage()
		local perRes = target:GetNWFloat("ixperbulletres")
		local flatRes = target:GetNWInt("ixflatbulletres")

		damage = damage * perRes
		damage = damage - flatRes

		-- Make sure we dont heal the player
		damage = math.max(damage, 0)

		if IsValid(ix.temp.Corpses[target]) then
			damage = 0
		end

		suitWear = suitWear + damage / 100

		dmginfo:SetDamage(damage)
	end

	-- Impact is a combat stat, resolved between bullet and rupture. Falls reduce damage but never wear equipment.
	if target:IsPlayer() and ix.suits.IsImpactDamage(dmginfo) then
		local damage = dmginfo:GetDamage()
		local perRes = target:GetNWFloat("ixperimpactres")
		local flatRes = target:GetNWInt("ixflatimpactres")

		damage = damage * perRes
		damage = damage - flatRes
		damage = math.max(damage, 0)

		if IsValid(ix.temp.Corpses[target]) then
			damage = 0
		end

		if not dmginfo:IsDamageType(DMG_FALL) then suitWear = suitWear + damage / 100 end

		dmginfo:SetDamage(damage)
	end

	-- Slash (Mutant) resistance
	if target:IsPlayer() and dmginfo:IsDamageType(DMG_SLASH) then
		local damage = dmginfo:GetDamage()
		local perRes = target:GetNWFloat("ixperslashres")
		local flatRes = target:GetNWInt("ixflatslashres")

		damage = damage * perRes
		damage = damage - flatRes

		-- Make sure we dont heal the player
		damage = math.max(damage, 0)

		if IsValid(ix.temp.Corpses[target]) then
			damage = 0
		end

		suitWear = suitWear + damage / 100

		dmginfo:SetDamage(damage)
	end

	if not target:IsPlayer() then return end

	local anomalyDamage = ix.suits.GetAnomalyDamage(target, dmginfo)

	if anomalyDamage ~= nil then
		suitWear = suitWear + anomalyDamage / 50
		dmginfo:SetDamage(anomalyDamage)
	end

	-- Artifacts judge the mitigated hit, and a hit they absorb must not wear any equipment.
	if hook.Run("CotzArtifactAbsorbDamage", target, dmginfo) then return end

	-- Radiation and psychic damage are handled before their respective health overrides.
	if not dmginfo:IsDamageType(DMG_RADIATION) and not dmginfo:IsDamageType(DMG_SONIC) then
		-- Headgear wear applies its own protection, so it needs the unmitigated damage.
		local mitigatedDamage = dmginfo:GetDamage()
		dmginfo:SetDamage(incomingDamage)
		ix.util.DamageHeadgear(target, dmginfo)
		dmginfo:SetDamage(mitigatedDamage)
	end

	if suitWear > 0 and not ix.suits.IsWearExempt(dmginfo) and ix.util.CanWearSuit(suit) then
		suit:SetData("durability", math.Clamp(suit:GetData("durability", 100) - suitWear, 0, 100))
	end
end

-- pvp disable blood decals
function PLUGIN:ScalePlayerDamage(ply, hitgroup, dmginfo)
	local attacker = dmginfo:GetAttacker()
	if ply:IsPlayer() and attacker:IsPlayer() and (ply ~= attacker) then
		if ply:GetLocalVar("inArena", false) and attacker:GetLocalVar("inArena", false) then
			return
		end
	end

	-- disable pvp
	if ix.config.Get("disablePVP", true) then
		local attacker = dmginfo:GetAttacker()
		if ply:IsPlayer() and attacker:IsPlayer() and (ply ~= attacker) then
			return true
		end
	end
end

local playerMeta = FindMetaTable("Player")

local function getGearProtection(item, field, fallbackField)
	local protection = item[field] or item[fallbackField] or 0
	if item.GetDurabilityScale then protection = protection * item:GetDurabilityScale() end

	return protection
end

function playerMeta:getPercentageBulletRes()
	local res = 1
	local char = self:GetCharacter()
	local items = char:GetInventory():GetItems()

	for _, v in pairs(items) do
		if v.isBodyArmor and v:GetData("equip") then
			res = res * v:getBR(v)
		end

		if v.br ~= nil and not v.isBodyArmor and v:GetData("equip") == true then
			res = res * (1 - getGearProtection(v, "br"))
		end
	end

	return ix.suits.CapDamageMultiplier(res)
end

function playerMeta:getFlatBulletRes()
	local res = 0
	local char = self:GetCharacter()
	local items = char:GetInventory():GetItems()

	for _, v in pairs(items) do
		if v.isBodyArmor and v:GetData("equip") then
			res = res + v:getFBR(v)
		end

		if v.fbr ~= nil and not v.isBodyArmor and v:GetData("equip") == true then
			res = res + getGearProtection(v, "fbr")
		end
	end

	-- Wishes adds +2 fbr
	if char:GetData("wishes", {})["fbsr"] then
		res = res + 2
	end

	return res
end

function playerMeta:getPercentageSlashRes()
	local res = 1
	local char = self:GetCharacter()
	local items = char:GetInventory():GetItems()

	for _, v in pairs(items) do
		if v.isBodyArmor and v:GetData("equip") then
			res = res * v:getSR(v)
		end

		if v.sr ~= nil and not v.isBodyArmor and v:GetData("equip") == true then
			res = res * (1 - getGearProtection(v, "sr"))
		end
	end

	return ix.suits.CapDamageMultiplier(res)
end

function playerMeta:getFlatSlashRes()
	local res = 0
	local char = self:GetCharacter()
	local items = char:GetInventory():GetItems()

	for _, v in pairs(items) do
		if v.isBodyArmor and v:GetData("equip") then
			res = res + v:getFSR(v)
		end

		if v.fsr ~= nil and not v.isBodyArmor and v:GetData("equip") == true then
			res = res + getGearProtection(v, "fsr")
		end
	end

	-- Wishes adds +2 fbr
	if char:GetData("wishes", {})["fbsr"] then
		res = res + 2
	end

	return res
end

function playerMeta:getPercentageAnomalyRes(field)
	field = field or "ar"
	local res = 1
	local char = self:GetCharacter()
	local items = char:GetInventory():GetItems()

	for _, v in pairs(items) do
		if v.isBodyArmor and v:GetData("equip") then
			res = res * v:getAR(field)
		end

		if not v.isBodyArmor and v:GetData("equip") == true then
			res = res * (1 - getGearProtection(v, field, "ar"))
		end
	end

	return ix.suits.CapDamageMultiplier(res)
end

function playerMeta:getFlatAnomalyRes(field)
	field = field or "far"
	local res = 0
	local char = self:GetCharacter()
	local items = char:GetInventory():GetItems()

	for _, v in pairs(items) do
		if v.isBodyArmor and v:GetData("equip") then
			res = res + v:getFAR(field)
		end

		if not v.isBodyArmor and v:GetData("equip") == true then
			res = res + getGearProtection(v, field, "far")
		end
	end

	-- Wishes adds +5 far
	if char:GetData("wishes", {})["far"] then
		res = res + 5
	end

	return res
end

function playerMeta:getPercentagePsyRes()
	local res = 1
	local char = self:GetCharacter()
	local items = char:GetInventory():GetItems()

	for _, v in pairs(items) do
		if v.isBodyArmor and v:GetData("equip") then
			res = res * v:getPR(v)
		end

		if v.pr ~= nil and not v.isBodyArmor and v:GetData("equip") == true then
			res = res * (1 - getGearProtection(v, "pr"))
		end
	end

	return ix.suits.CapDamageMultiplier(res)
end

function playerMeta:getFlatPsyRes()
	local res = 0
	local char = self:GetCharacter()
	local items = char:GetInventory():GetItems()

	for _, v in pairs(items) do
		if v.isBodyArmor and v:GetData("equip") then
			res = res + v:getFPR(v)
		end

		if v.fpr ~= nil and not v.isBodyArmor and v:GetData("equip") == true then
			res = res + getGearProtection(v, "fpr")
		end
	end

	return res
end

function playerMeta:getEquippedBodyArmor()
	local char = self:GetCharacter()
	local inventory = char:GetInventory()
	if inventory then
		local items = char:GetInventory():GetItems(true)

		for _, v in pairs(items) do
			if v.isBodyArmor and v:GetData("equip") then
				return v
			end
		end

		return nil
	end

	return nil
end

function playerMeta:getEquippedHelmet()
	local char = self:GetCharacter()
	local inventory = char:GetInventory()
	if inventory then
		local items = char:GetInventory():GetItems(true)

		for _, v in pairs(items) do
			if v.isHelmet and v:GetData("equip") then
				return v
			end
		end

		return nil
	end

	return nil
end

function playerMeta:getEquippedGasmask()
	local char = self:GetCharacter()
	local inventory = char:GetInventory()
	if inventory then
		local items = char:GetInventory():GetItems(true)

		for _, v in pairs(items) do
			if v.isGasmask and v:GetData("equip") then
				return v
			end
		end

		return nil
	end

	return nil
end

function playerMeta:RecalculateResistances()
	self:SetNWFloat("ixperbulletres", self:getPercentageBulletRes())
	self:SetNWInt("ixflatbulletres", self:getFlatBulletRes())
	self:SetNWFloat("ixperslashres", self:getPercentageSlashRes())
	self:SetNWInt("ixflatslashres", self:getFlatSlashRes())
	self:SetNWFloat("ixperanomres", self:getPercentageAnomalyRes())
	self:SetNWInt("ixflatanomres", self:getFlatAnomalyRes())
	for _, definition in ipairs(ix.suits.GetProtectionFamilies()) do
		self:SetNWFloat("ixper" .. definition.network .. "res", self:getPercentageAnomalyRes(definition.field))
		self:SetNWInt("ixflat" .. definition.network .. "res", self:getFlatAnomalyRes(definition.flatField))
	end
	self:SetNWFloat("ixperpsyres", self:getPercentagePsyRes())
	self:SetNWInt("ixflatpsyres", self:getFlatPsyRes())
end

function playerMeta:ReevaluateOverlay()
	local char = self:GetCharacter()
	local inventory = char:GetInventory()
	if inventory then
		local items = char:GetInventory():GetItems(true)

		for _, v in pairs(items) do
			if v.overlayPath and v:GetData("equip") then
				self:SetNetVar("gasmask", false)
			else
				self:SetNetVar("gasmask", true)
			end
		end
	end
end

-- function playerMeta:ReevaluateGasmaskDSP()
--     if self:getEquippedGasmask() then
--         self:SetDSP(31)
--     end
-- end

-- function playerMeta:ApplyDSPGasmask()
--     self:SetDSP(31)
-- end

-- function playerMeta:UnApplyDSPGasmask()
--     self:SetDSP(1)
-- end

function PLUGIN:EntityEmitSound(sndTable)
	local client = sndTable.Entity
	if client and IsValid(client) and client:IsPlayer() and client:GetCharacter() then
		local gasmaskequip = client:getEquippedGasmask()

		if gasmaskequip then
			local sndName = sndTable.SoundName:lower()

			if sndName:find("male") or sndName:find("voice") then
				sndTable.DSP = 15
			end

			return true
		end
	end
end

function PLUGIN:PostPlayerLoadout(client)
	client:RecalculateResistances()
	client:ReevaluateOverlay()
	-- client:ReevaluateGasmaskDSP()
end

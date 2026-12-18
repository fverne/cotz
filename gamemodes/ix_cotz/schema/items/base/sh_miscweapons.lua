ITEM.name = "Weapon"
ITEM.description = "A Weapon."
ITEM.category = "Weapons"
ITEM.model = "models/weapons/w_pistol.mdl"
ITEM.longdesc = nil

ITEM.width = 2
ITEM.height = 2
ITEM.price = 0

ITEM.class = "weapon_pistol"
ITEM.isWeapon = true
ITEM.isGrenade = false
ITEM.weaponCategory = "sidearm"
ITEM.equipIcon = ix.util.GetMaterial("cotz/gamma_icons/equip.png")

ITEM.weight = 0

-- Inventory drawing
if (CLIENT) then
	local Texture2 = Material("cotz/panels/hp1.png", "noclamp smooth") 

	function ITEM:PaintOver(item, w, h)
		//Equipsquare
		if (item:GetData("equip")) then
			surface.SetDrawColor(ix.cotzIcons.equippedColor)
			--surface.DrawRect(w - 14, h - 14, 8, 8)
		else
			surface.SetDrawColor(ix.cotzIcons.unequippedColor)
		end

		surface.SetMaterial(item.equipIcon)
		surface.DrawTexturedRect(w-23,h-23,19,19)

		local dura = 0

		if item.isPoachKnife then
			dura = ix.poaching.GetSharpness(item)
		elseif (item:GetData("durability", false)) then
			dura = item:GetData("durability",0)
		end

		//durability
		if dura ~= 0 or item.isPoachKnife then
			surface.SetMaterial(Texture2)
			surface.SetDrawColor(Color(120, 120, 120, 255))
			surface.DrawTexturedRectUV(5, h - 10, 38, 4.6, 0, 0, 0.2, 1)

			surface.SetMaterial(Texture2)
			if item.isPoachKnife and dura > ix.poaching.Sharpness.default then
				surface.SetDrawColor(80, 160, 255, 255)
			elseif dura >= 80 then
				surface.SetDrawColor(Color(120, 255, 120, 255))
			elseif (dura >= 60) then 
				surface.SetDrawColor(Color(180, 255, 120, 255))
			elseif (dura >= 40) then 
				surface.SetDrawColor(Color(255, 255, 120, 255))
			elseif (dura >= 20) then 
				surface.SetDrawColor(Color(255, 180, 120, 255))
			elseif (dura > 0) then 
				surface.SetDrawColor(Color(255, 120, 120, 255))	
			end
			surface.DrawTexturedRectUV(5, h - 10, math.Clamp(dura/100, 0, 1)*38, 4.6, 0, 0, math.Clamp(dura/100, 0, 1)*0.2, 1)
		end	
	end
end

function ITEM:GetDescription()
	local description = self:GetData("description", self.description)
	if self.entity or not self.longdesc or self.longdesc == "" then return description end

	return description .. "\n\n" .. self.longdesc
end

function ITEM:PopulateTooltip(tooltip)

    if (!self.entity) then
        if self.weaponCategory == "secondary" then
			ix.util.PropertyDesc2(tooltip, "Secondary Weapon", ix.cotzIcons.propertyColor, ix.util.GetMaterial("cotz/gamma_icons/equip.png"))
		elseif self.weaponCategory == "primary" then
			ix.util.PropertyDesc2(tooltip, "Primary Weapon", ix.cotzIcons.propertyColor, ix.util.GetMaterial("cotz/gamma_icons/equip.png"))
		elseif self.weaponCategory == "knife" then
			ix.util.PropertyDesc2(tooltip, "Knife", ix.cotzIcons.propertyColor, ix.util.GetMaterial("cotz/gamma_icons/equip.png"))
		elseif self.weaponCategory == "artifactdetector" then
			ix.util.PropertyDesc2(tooltip, "Artifact Detector", ix.cotzIcons.propertyColor, ix.util.GetMaterial("cotz/gamma_icons/equip.png"))
        end
    end

    if (self.PopulateTooltipIndividual) then
		self:PopulateTooltipIndividual(tooltip)
    end
end

-- On item is dropped, Remove a weapon from the player and keep the ammo in the item.
ITEM:Hook("drop", function(item)
	local inventory = ix.item.inventories[item.invID]

	if (!inventory) then
		return
	end

	-- the item could have been dropped by someone else (i.e someone searching this player), so we find the real owner
	local owner

	for client, character in ix.util.GetCharacters() do
		if (character:GetID() == inventory.owner) then
			owner = client
			break
		end
	end

	if (!IsValid(owner)) then
		return
	end

	if (item:GetData("equip")) then
		item:SetData("equip", nil)

		owner.carryWeapons = owner.carryWeapons or {}

		local weapon = owner.carryWeapons[item.weaponCategory]

		if (!IsValid(weapon)) then
			weapon = owner:GetWeapon(item.class)
		end

		if (IsValid(weapon)) then
			owner:StripWeapon(item.class)
			owner.carryWeapons[item.weaponCategory] = nil
			owner:EmitSound("stalkersound/inv_drop.mp3", 80)
		end

		item:RemovePAC(owner)
	end
end)

-- On player uneqipped the item, Removes a weapon from the player and keep the ammo in the item.
ITEM.functions.EquipUn = { -- sorry, for name order.
	name = "unequip",
	tip = "unequipTip",
	icon = "cotz/gamma_icons/unequip.png",
	OnRun = function(item)
		ix.util.PlayerPerformItemAction(item.player, item, "Unequipping...", ix.config.Get("weaponTimings", 4), function(ply)
			item:Unequip(ply, true)
		end)
		return false
	end,
	OnCanRun = function(item)
		local client = item.player

		return !IsValid(item.entity) and IsValid(client) and item:GetData("equip") == true and
			hook.Run("CanPlayerUnequipItem", client, item) != false and item.invID == item.player:GetCharacter():GetInventory():GetID()
	end
}

-- On player eqipped the item, Gives a weapon to player and load the ammo data from the item.
ITEM.functions.Equip = {
	name = "equip",
	tip = "equipTip",
	icon = "cotz/gamma_icons/equip.png",
	OnRun = function(item)
		ix.util.PlayerPerformItemAction(item.player, item, "Equipping...", ix.config.Get("weaponTimings", 4), function(ply)
			if item.invID != ply:GetCharacter():GetInventory():GetID() then return end
			item:Equip(ply)
		end)
		return false
	end,
	OnCanRun = function(item)
		local client = item.player

		return !IsValid(item.entity) and IsValid(client) and item:GetData("equip") != true and
			hook.Run("CanPlayerEquipItem", client, item) != false and item.invID == item.player:GetCharacter():GetInventory():GetID()
	end
}

function ITEM:WearPAC(client)
	if (ix.pac and self.pacData) then
		client:AddPart(self.uniqueID, self)
	end
end

function ITEM:RemovePAC(client)
	if (ix.pac and self.pacData) then
		client:RemovePart(self.uniqueID)
	end
end

function ITEM:Equip(client)
	local items = client:GetCharacter():GetInventory():GetItems()

	client.carryWeapons = client.carryWeapons or {}

	for _, v in pairs(items) do
		if (v.id != self.id) then
			local itemTable = ix.item.instances[v.id]

			if (!itemTable) then
				client:NotifyLocalized("tellAdmin", "wid!xt")

				return false
			else
				if (itemTable.isWeapon and client.carryWeapons[self.weaponCategory] and itemTable:GetData("equip")) then
					--client:NotifyLocalized("weaponSlotFilled", self.weaponCategory)

					--return false
					if (itemTable.weaponCategory == self.weaponCategory) then
						itemTable:Unequip(client)
					end
				end
			end
		end
	end

	if (client:HasWeapon(self.class)) then
		client:StripWeapon(self.class)
	end

	local weapon = client:Give(self.class, !self.isGrenade)

	if (IsValid(weapon)) then

		client.carryWeapons[self.weaponCategory] = weapon
		client:SelectWeapon(weapon:GetClass())
		client:EmitSound("stalkersound/items/inv_items_wpn_1.ogg")

		self:SetData("equip", true)

		weapon.ixItem = self

		if (self.OnEquipWeapon) then
			self:OnEquipWeapon(client, weapon)
		end
	else
		print(Format("[Helix] Cannot equip weapon - %s does not exist!", self.class))
	end
end

function ITEM:OnInstanced(invID, x, y)

end

function ITEM:Unequip(client, bPlaySound, bRemoveItem)
	client.carryWeapons = client.carryWeapons or {}

	local weapon = client.carryWeapons[self.weaponCategory]

	if (!IsValid(weapon)) then
		weapon = client:GetWeapon(self.class)
	end

	if (IsValid(weapon)) then
		weapon.ixItem = nil

		client:StripWeapon(self.class)
	else
		print(Format("[Helix] Cannot unequip weapon - %s does not exist!", self.class))
	end

	if (bPlaySound) then
		client:EmitSound("stalkersound/inv_slot.mp3")
	end

	client.carryWeapons[self.weaponCategory] = nil
	self:SetData("equip", nil)
	self:RemovePAC(client)

	if (self.OnUnequipWeapon) then
		self:OnUnequipWeapon(client, weapon)
	end

	if (bRemoveItem) then
		self:Remove()
	end
end

function ITEM:CanTransfer(oldInventory, newInventory)
	if (newInventory and self:GetData("equip")) then
		local owner = self:GetOwner()

		if (IsValid(owner)) then
			owner:NotifyLocalized("equippedWeapon")
		end

		return false
	end

	return true
end

function ITEM:OnLoadout()
	if (self:GetData("equip")) then
		local client = self.player
		client.carryWeapons = client.carryWeapons or {}

		local weapon = client:Give(self.class)

		if (IsValid(weapon)) then
			client.carryWeapons[self.weaponCategory] = weapon
			weapon.ixItem = self
		else
			print(Format("[Helix] Cannot give weapon - %s does not exist!", self.class))
		end
	end
end

function ITEM:OnSave()
	local weapon = self.player:GetWeapon(self.class)
end

function ITEM:OnRemoved()
	local inventory = ix.item.inventories[self.invID]
	local owner = inventory and inventory.GetOwner and inventory:GetOwner()

	if IsValid(owner) and owner:IsPlayer() and self:GetData("equip", false) then
		local weapon = owner:GetWeapon(self.class)
		if IsValid(weapon) and weapon.ixItem ~= self then return end

		if IsValid(weapon) then
			weapon:Remove()
		end

		self:RemovePAC(owner)
	end
end

hook.Add("PlayerDeath", "ixStripClip", function(client)
	client.carryWeapons = {}

	for _, v in pairs(client:GetCharacter():GetInventory():GetItems()) do
		if (v.isWeapon and v:GetData("equip")) then

			if (v.pacData) then
				v:RemovePAC(client)
			end
		end
	end
end)

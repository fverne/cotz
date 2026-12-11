local PLUGIN = PLUGIN
PLUGIN.name = "Buffs and Debuffs"
PLUGIN.author = "Black Tea (NS 1.0), Neon (NS 1.1), verne (Helix)"
PLUGIN.desc = "Sometimes, You get sick or high. DrunkyBlur by Spy."
PLUGIN.buffs = {}

local playerMeta = FindMetaTable("Player")
local PASSIVE_BUFF_VAR = "cotzPassiveBuffs"
local PASSIVE_BUFF_FLAGS = {
	buff_passivehealthregen = 1,
	buff_townradprotect = 2,
}

ix.util.Include("sh_buffs.lua")
ix.util.Include("sh_buffhooks.lua")
ix.util.Include("sh_bleeding.lua")
ix.util.Include("sv_persistence.lua")
ix.util.Include("cl_hud.lua")

-- player:GetBuffs()
-- returns table
-- This function gets one's all buffs.
function playerMeta:GetBuffs()
	if SERVER then
		if not self.cotzBuffs then self.cotzBuffs = table.Copy(self:GetNetVar("buffs", {})) end
		return self.cotzBuffs
	end

	return self:GetNetVar("buffs", {})
end

-- player:AddBuff( string [Buff's unique name] )
-- returns table or boolean( false )
-- This function allows you handle buffs
function playerMeta:HasBuff( strBuff )
	local flag = PASSIVE_BUFF_FLAGS[strBuff]
	if CLIENT and flag then
		return self == LocalPlayer() and bit.band(self:GetLocalVar(PASSIVE_BUFF_VAR, 0), flag) ~= 0
	end

	return self:GetBuffs()[strBuff]
end

function PLUGIN:GetBuff( strBuff )
	return self.buffs[str]
end

if (SERVER) then
	local function getPassiveFlags(client)
		local flags = 0
		for name, flag in pairs(PASSIVE_BUFF_FLAGS) do
			if client:HasBuff(name) then flags = flags + flag end
		end

		return flags
	end

	local function syncBuff(client, name)
		if not PASSIVE_BUFF_FLAGS[name] then
			local publicBuffs = {}
			for key, data in pairs(client:GetBuffs()) do
				if not PASSIVE_BUFF_FLAGS[key] then publicBuffs[key] = data end
			end
			client:SetNetVar("buffs", publicBuffs)
			return
		end

		if client.cotzPassiveBuffSync or getPassiveFlags(client) == client:GetLocalVar(PASSIVE_BUFF_VAR, 0) then
			return
		end

		-- An effect can expire and renew during the same tick.
		client.cotzPassiveBuffSync = true
		timer.Simple(0, function()
			if not IsValid(client) then return end
			client.cotzPassiveBuffSync = nil
			local flags = getPassiveFlags(client)
			if flags ~= client:GetLocalVar(PASSIVE_BUFF_VAR, 0) then
				client:SetLocalVar(PASSIVE_BUFF_VAR, flags)
			end
		end)
	end

	-- player:AddBuff( string [Buff's unique name], integer [Buff's Duration Time], table [Parameters] )
	-- This function allows you to add some buffs to player.
	function playerMeta:AddBuff( strBuff, intDuration, parameter ) 
		if intDuration < 0 then intDuration = 1000000 end
		local tblBuffs = self:GetBuffs()
		local tblBuffInfo = PLUGIN.buffs[strBuff]
		if tblBuffInfo and tblBuffInfo.onbuffed then
			if self:HasBuff( strBuff ) then
				self:RemoveBuff(strBuff, parameter)
			end
			tblBuffInfo.onbuffed( self, parameter )
		end
		tblBuffs[ strBuff ] = { CurTime() + intDuration, parameter }
		hook.Call( "OnBuffed", GAMEMODE, strBuff, intDuration, parameter )
		syncBuff(self, strBuff)
	end
	
	function playerMeta:RemoveBuff(buffName, parameters)
		local currentBuffs = self:GetBuffs()
		local buff = currentBuffs[buffName]
		if not buff then return end

		parameters = parameters or buff[2]
		local definition = PLUGIN.buffs[buffName]
		if definition and definition.ondebuffed then
			definition.ondebuffed(self, parameters)
		end

		currentBuffs[buffName] = nil
		hook.Call("OnDebuffed", GAMEMODE, buffName, nil, parameters)
		syncBuff(self, buffName)
	end
	
	-- player:Think( )
	-- This hook handles every player's buff effect.
	-- I suggest you do not touch this function unless you know what you're doing.
	function PLUGIN:Think()
		self:ProcessBleeding()

		for _, v in player.Iterator() do
			if IsValid(v) and v:Alive() then self:ProcessBandageClotting(v) end
			local tblBuffs = v:IsValid() and v:Alive() and v:GetBuffs() or {}
			for name, dat in pairs( tblBuffs ) do
				local tblBuffInfo = self.buffs[ name ]
				if dat[1] <= CurTime() then
					v:RemoveBuff( name, dat[2] )
				elseif tblBuffInfo and tblBuffInfo.func then
					tblBuffInfo.func( v, dat[2] )
				end
			end
		end
	end

else

	function PLUGIN:Think()
		for _, v in player.Iterator() do
			local tblBuffs = v:IsValid() and v:Alive() and v:GetBuffs() or {}
			for name, dat in pairs( tblBuffs ) do
				local tblBuffInfo = self.buffs[ name ]
				if tblBuffInfo and tblBuffInfo.cl_func then
					tblBuffInfo.cl_func( v, dat[2] )
				end
			end
		end
	end

end

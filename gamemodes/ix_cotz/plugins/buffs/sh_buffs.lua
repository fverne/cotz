--[[
	PLUGIN.buffs[ << string, Buff's Unique Name>> ] = { -- This is the unique name for identifying the buff.
		name =<< string, Buff's Display Name>>, -- This is the display name of the buff. 
		desc = << string, Buff's Description>>, -- This is the description of this buff.
		nodisp = << boolean, Buff's Display Factor >>, -- This is the factor for displaying this buff. ( For advaced scripters )
		func = << function, Buff's Think Function >>,
		onbuffed = << function, Buff's Function that executes on buffed >>, 
		onunbuffed = << function, Buff's Function that executes on Unbuffed >>, 
	}
]]--

local PLUGIN = PLUGIN
ix.command.Add("CheckBuffs", {
	superAdminOnly = true,
	arguments = {
		ix.type.player,
	},
	OnRun = function(self, client, target)
		client:PrintMessage(HUD_PRINTCONSOLE, table.ToString(target:GetBuffs()))
	end
})
PLUGIN.buffs[ "buff_slowheal" ] = {
	name = "Healing",
	desc = "You're healing.",
	func = function( player, parameter)
		player.timeNextHeal = player.timeNextHeal or CurTime()
		if player.timeNextHeal < CurTime() then
			player:SetHealth(math.Clamp(player:Health() + (parameter.amount or 1), 0, player:GetMaxHealth()))

			player.timeNextHeal = CurTime() + 1
		end
	end,
}

PLUGIN.buffs[ "buff_rapidheal" ] = {
	name = "Healing",
	desc = "You're healing.",
	func = function( player, parameter)
		player.timeNextFastHeal = player.timeNextFastHeal or CurTime()
		if player.timeNextFastHeal < CurTime() then
			player:SetHealth(math.Clamp(player:Health() + (parameter.amount or 1), 0, player:GetMaxHealth()))

			player.timeNextFastHeal = CurTime() + 0.5
		end
	end,
}

PLUGIN.buffs[ "buff_staminarestore" ] = {
	name = "Energy",
	desc = "You're restoring energy faster.",
	func = function( player, parameter)
		player.timeNextTickStam = player.timeNextTickStam or CurTime()
		if player.timeNextTickStam < CurTime() then
			player:SetLocalVar("stm", math.min(player:GetLocalVar("stm", 100) + (parameter.amount or 1), 100))

			player.timeNextTickStam = CurTime() + 0.5
		end
	end,
}

PLUGIN.buffs[ "buff_radiationremoval" ] = {
	name = "Antirad",
	desc = "You're becoming less radioactive.",
	func = function( player, parameter)
		player.timeNextTickRadRem = player.timeNextTickRadRem or CurTime()
		if player.timeNextTickRadRem < CurTime() then
			player:addRadiation(-parameter.amount)

			player.timeNextTickRadRem = CurTime() + 0.5
		end
	end,
}

PLUGIN.buffs[ "buff_psyheal" ] = {
	name = "Psyheal",
	desc = "Your mind is clearing up.",
	func = function( player, parameter)
		player.timeNextTickPsyHeal = player.timeNextTickPsyHeal or CurTime()
		if player.timeNextTickPsyHeal < CurTime() then
			player:HealPsyHealth(parameter.amount)

			player.timeNextTickPsyHeal = CurTime() + 0.5
		end
	end,
}

PLUGIN.buffs[ "buff_radprotect" ] = {
	name = "Radiation Protection",
	desc = "You're protected from radiation.",
	func = function( player, parameter)
		
	end,
}
PLUGIN.buffs[ "buff_passivehealthregen" ] = {
	name = "Passive Regeneration",
	desc = "You're slowly regaining health.",
	func = function( player, parameter)
		
	end,
}

PLUGIN.buffs[ "buff_townradprotect" ] = {
	name = "Town Radiation Protection",
	desc = "You're protected from radiation around safe areas.",
	func = function( player, parameter)
		
	end,
}

PLUGIN.buffs[ "buff_psysuppress" ] = {
	name = "Psy Suppression",
	desc = "Psychic effects are suppressed.",
	func = function( player, parameter)
		
	end,
	onbuffed = function( player, parameter )
		player:SetNWBool("ix_psysuppressed", true)
	end,
	ondebuffed = function( player, parameter )
		player:SetNWBool("ix_psysuppressed", false)
	end,
}

PLUGIN.buffs[ "buff_psyblock" ] = {
	name = "Psyblock",
	desc = "You're protected from psychic attacks.",
	func = function( player, parameter)
		
	end,
	onbuffed = function( player, parameter )
		player:SetNWFloat("ixflatpsyres", player:GetNWFloat("ixflatpsyres",0) + parameter.amount )
	end,
	ondebuffed = function( player, parameter )
		player:SetNWFloat("ixflatpsyres", player:GetNWFloat("ixflatpsyres",0) - parameter.amount )
	end,
}

PLUGIN.buffs[ "debuff_radiation" ] = {
	name = "Radiation",
	desc = "You're becoming radioactive.",
	func = function( player, parameter)
		player.timeNextTickRad = player.timeNextTickRad or CurTime()
		if player.timeNextTickRad < CurTime() then
			player:addRadiation(parameter.amount)

			player.timeNextTickRad = CurTime() + 0.5
		end
	end,
}

PLUGIN.buffs[ "debuff_psy" ] = {
	name = "Psychic",
	desc = "You're becoming less sane.",
	func = function( player, parameter)
		player.timeNextTickPsyDmg = player.timeNextTickPsyDmg or CurTime()
		if player.timeNextTickPsyDmg < CurTime() then
			player:DamagePsyHealth(parameter.amount)

			player.timeNextTickPsyDmg = CurTime() + 0.5
		end
	end,
}

/*
PLUGIN.buffs[ "leghurt" ] = {
	name = "Leg Injury",
	desc = "Your legs are injured and your movement has been handicapped.",
	onbuffed = function( player, parameter )
		if not player:HasBuff( "leghurt" ) then
			player:ChatPrint( nut.lang.Get("buff_legs_injured") )
		end
	end,
	ondebuffed = function( player, parameter )
		if not player:Alive() then return end
		if player:HasBuff( "leghurt" ) then
			player:ChatPrint( nut.lang.Get("buff_legs_restored") )
		end
	end,
	func = function( player, parameter)
		player.timeNextMoan = player.timeNextMoan or CurTime()
		if player.timeNextMoan < CurTime() then
			local gender = player.character:GetVar( "gender" )
			player:EmitSound( Format( "vo/npc/%s01/pain0%d.wav", gender, math.random( 1, 9 ) ) )
			player.timeNextMoan = CurTime() + 5
			player:ScreenFadeOut(.5, Color(255, 50, 50, 50))
		end
	end,
}
*/

PLUGIN.buffs[ "buff_hijump" ] = {
	name = "High Jump",
	desc = "You can jump high.",
	func = function( player, parameter)
		
	end,
	onbuffed = function( player, parameter )
		local jumpval = ix.config.Get("jumpPower")
		player:SetJumpPower(jumpval + parameter.amount)
	end,
	ondebuffed = function( player, parameter )
		local jumpval = ix.config.Get("jumpPower")
		player:SetJumpPower(jumpval)
	end,
}

local function updateSprintWeight(client)
	local character = client:GetCharacter()
	if not character then return end

	timer.Simple(0, function()
		if IsValid(client) and client:GetCharacter() == character then
			ix.weight.Update(character)
		end
	end)
end

PLUGIN.buffs[ "buff_lightningsprint" ] = {
	name = "Lightning Sprint",
	desc = "You move quickly, but at what cost?",
	func = function( player, parameter)
		player.timeNextTickSpdDmg = player.timeNextTickSpdDmg or CurTime()
		if player:GetNetVar("brth", false) or player:Health() <= 10 then
			player:RemoveBuff("buff_lightningsprint")
			return
		end
		if player.timeNextTickSpdDmg < CurTime() then
			player:SetHealth(player:Health() - parameter.dps)
			player:EmitSound("anomaly/electra_blast1.mp3",70, 180)
			ParticleEffect( "myasorubka_activated", player:GetPos(), Angle( 0, 0, 0 ) )
			player.timeNextTickSpdDmg = CurTime() + 1
		end
	end,
	onbuffed = function( player, parameter )
		if player:GetNetVar("brth", false) or player:Health() <= 10 then
			player:RemoveBuff("buff_lightningsprint")
			return
		end
		updateSprintWeight(player)

	end,
	ondebuffed = function( player, parameter )
		updateSprintWeight(player)
	end,
}

PLUGIN.buffs[ "buff_sprintboost" ] = {
	name = "Sprint Boost",
	desc = "You move quickly",
	func = function( player, parameter)
	end,
	onbuffed = function( player, parameter )
		updateSprintWeight(player)
	end,
	ondebuffed = function( player, parameter )
		updateSprintWeight(player)
	end,
}

PLUGIN.buffs[ "buff_meditation" ] = {
	-- { min = 1, max = 3, aoe = 300, aoeMult = 1, healthNoStop = true, damageNoStop = true }
	name = "Meditation",
	desc = "Slowly regenerate health while not moving",
	func = function( player, parameter)
		player.timeNextMeditatonTick = player.timeNextMeditatonTick or CurTime() + 1
		player.timeNextMeditatonTickSound = player.timeNextMeditatonTickSound or CurTime()

		if (player:Health() < player.meditationHealth and not parameter.damageNoStop) 
		or (player:Health() == player:GetMaxHealth() and not parameter.healthNoStop) 
		or not player:GetNetVar("ix_hasBlackScreen") then 
			player:RemoveBuff("buff_meditation")  
			return
		end

		player.meditationHealth = player:Health()
		if CurTime() > player.timeNextMeditatonTickSound then
			player:StopSound("sleep/heartbeat.ogg")
			player:EmitSound("sleep/heartbeat.ogg")
			player.timeNextMeditatonTickSound = CurTime() + 1.2
		end
		if CurTime() > player.timeNextMeditatonTick then
			player:SetHealth(math.Clamp(player:Health() + player.meditationHealing, 0, player:GetMaxHealth()))
			player.timeNextMeditatonTick = CurTime() + 1
			if parameter.aoe then
				for _, v in ipairs(ents.FindInSphere(player:GetPos(), parameter.aoe)) do
     				if v:IsPlayer() and v:Alive() and v ~= player then
     					v:AddBuff("buff_meditation_tick", 2, {amount = player.meditationHealing * parameter.aoeMult}) 
     				end
     			end
     		end
			player.meditationHealing = math.min(player.meditationHealing + 0.5, parameter.max)
		end
	end,
	onbuffed = function( player, parameter )
		player.meditationHealth = player:Health()
		player.meditationHealing = parameter.min
		ix.util.PlayerPerformBlackScreenAction(player, "Meditating", parameter.dur or 60, function(player) 
		end)
	end,
	ondebuffed = function( player, parameter )
		player.timeNextMeditatonTick = nil
		ix.util.PlayerActionInterrupt(player) 
		player:StopSound("sleep/heartbeat.ogg")
	end,
}
PLUGIN.buffs["buff_bandageclotting"] = {
	name = "Clotting",
	desc = "Your bandage is helping the wound clot.",
	onbuffed = function(client)
		client.cotzClottingTime = CurTime()
		client.cotzClottingCharacter = client:GetCharacter()
	end,
}

PLUGIN.buffs[ "buff_meditation_tick" ] = {
	name = "MeditationTick",
	desc = "Regenerative tick as a AOE recipient",
	func = function( player, parameter)
	end,
	onbuffed = function( player, parameter )
		player:SetHealth(math.Clamp(player:Health() + parameter.amount, 0, player:GetMaxHealth()))
	end,
	ondebuffed = function( player, parameter )
	end,
}

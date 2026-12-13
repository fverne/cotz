-- Schema info
Schema.name = "STALKER: Call of the Zone"
Schema.author = "gumlefar, verne, cyanide, the cotz community"
Schema.description = "A multiplayer STALKER gamemode"
--Schema.logo = "vgui/background/wallpaper.jpg"

ix.util.Include("libs/thirdparty/sh_netstream2.lua")

-- Additional files that aren't auto-included should be included here. Note that ix.util.Include will take care of properly
-- using AddCSLuaFile, given that your files have the proper naming scheme.

-- You could technically put most of your schema code into a couple of files, but that makes your code a lot harder to manage -
-- especially once your project grows in size. The standard convention is to have your miscellaneous functions that don't belong
-- in a library reside in your cl/sh/sv_schema.lua files. Your gamemode hooks should reside in cl/sh/sv_hooks.lua. Logical
-- groupings of functions should be put into their own libraries in the libs/ folder. Everything in the libs/ folder is loaded
-- automatically.
ix.util.Include("cl_schema.lua")
ix.util.Include("sv_schema.lua")

ix.util.Include("cl_skin.lua")

ix.util.Include("cl_hooks.lua")
ix.util.Include("sh_hooks.lua")
ix.util.Include("sv_hooks.lua")

-- You'll need to manually include files in the meta/ folder, however.
ix.util.Include("meta/sh_item.lua")
ix.util.Include("meta/sh_itemstack.lua")
ix.util.Include("meta/sh_inventory.lua")
ix.util.Include("meta/sv_character.lua")
ix.util.Include("meta/sv_player.lua")


ix.flag.Add("1", "Trader.")
ix.flag.Add("A", "Admin")
ix.flag.Add("N", "Event/Customization")

ALWAYS_RAISED["weapon_flashlight"] = true
ALWAYS_RAISED["stalker_bolt"] = true
ALWAYS_RAISED["cw_anomaly_bolt"] = true
ALWAYS_RAISED["detector_bear"] = true
ALWAYS_RAISED["detector_veles"] = true
ALWAYS_RAISED["detector_echo"] = true
ALWAYS_RAISED["guitar"] = true

ix.currency.symbol = "RU" -- the rubles symbol was an issue for people not with UTF-8 or whatever was used
ix.currency.singular = "ruble"
ix.currency.plural = "rubles"

-- We will use this better later
local stalker_models = { 	
	["models/stalkerisaac/playermodel/male_01_anorak.mdl"] = true,
	["models/stalkerisaac/playermodel/male_01_io7a.mdl"] = true,
	["models/stalkerisaac/playermodel/male_01_sunrise.mdl"] = true,
	["models/stalkerisaac/playermodel/male_01_sunset.mdl"] = true,
	["models/stalkerisaac/playermodel/male_01_wind.mdl"] = true,
	["models/stalkerisaac/playermodel/male_01_berill.mdl"] = true,
	["models/stalkerisaac/playermodel/male_01_radsuit.mdl"] = true,
	["models/stalkerisaac/playermodel/male_01_skat.mdl"] = true,
	["models/stalkerisaac/playermodel/male_01_cs2.mdl"] = true,
	["models/stalkerisaac/playermodel/male_01_cs3.mdl"] = true,
	["models/stalkerisaac/playermodel/male_01_cs4.mdl"] = true,
	["models/nasca/stalker/male_berill1.mdl"] = true,
	["models/nasca/stalker/male_sunset_lone.mdl"] = true,
	["models/nasca/stalker/male_ssp_eco.mdl"] = true,
	["models/nasca/stalker/male_eagle_lone.mdl"] = true,
	["models/nasca/stalker/male_expedition.mdl"] = true,
	["models/nasca/stalker/male_gagarin.mdl"]= true,
	["models/nasca/stalker/male_jupiter_duty.mdl"]= true,
	["models/nasca/stalker/male_jupiter_eco.mdl"]= true,
	["models/nasca/stalker/male_nbc_lone.mdl"] = true,
	["models/nasca/stalker/male_nbc_duty.mdl"] = true,
	["models/nasca/stalker/male_nbc_free.mdl"] = true,
	["models/nasca/stalker/male_nbc_mono.mdl"] = true,
	["models/nasca/stalker/male_seva_lone.mdl"] = true,
	["models/nasca/stalker/male_seva_duty.mdl"] = true,
	["models/nasca/stalker/male_seva_free.mdl"] = true,
	["models/nasca/stalker/male_seva_merc.mdl"] = true,
	["models/nasca/stalker/male_seva_eco.mdl"] = true,
	["models/nasca/stalker/male_seva_mono.mdl"] = true,

	["models/cotz/sectorfour/male_anorak.mdl"] = true,
	["models/cotz/sectorfour/male_berill1.mdl"] = true,
	["models/cotz/sectorfour/male_berill5m.mdl"] = true,
	["models/cotz/sectorfour/male_cs1.mdl"] = true,
	["models/cotz/sectorfour/male_cs1a.mdl"] = true,
	["models/cotz/sectorfour/male_cs1b.mdl"] = true,
	["models/cotz/sectorfour/male_cs2.mdl"] = true,
	["models/cotz/sectorfour/male_cs4.mdl"] = true,
	["models/cotz/sectorfour/male_exoskeleton.mdl"] = true,
	["models/cotz/sectorfour/male_hawk.mdl"] = true,
	["models/cotz/sectorfour/male_nbc_lone.mdl"] = true,
	["models/cotz/sectorfour/male_outfit_expedition.mdl"] = true,
	["models/cotz/sectorfour/male_outfit_novice.mdl"] = true,
	["models/cotz/sectorfour/male_psz9.mdl"] = true,
	["models/cotz/sectorfour/male_seva.mdl"] = true,
	["models/cotz/sectorfour/male_ssp99.mdl"] = true,
	["models/cotz/sectorfour/male_stingray9.mdl"] = true,
	["models/cotz/sectorfour/male_sunrise.mdl"] = true,
	["models/cotz/sectorfour/male_trenchcoat.mdl"] = true,
}

for k, v in pairs(stalker_models) do
	player_manager.AddValidModel("stalker_default", k)
	ix.anim.SetModelClass(k, "player")
	util.PrecacheModel(k)
end

player_manager.AddValidHands( "stalker_default", "models/flaymi/hands/wpn_hand_no_outfit.mdl", 0, 0 )

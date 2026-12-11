local RENAMES = {
	akm = "akms",
	an94k = "an94",
	ar159mm = "udp9",
	beretta92 = "m9a3",
	fnfal = "sa58",
	fort12 = "fort17",
	gamma_ithacam37_stakeout_20x70 = "gamma_ithacam37_stakeout_410",
	glock18 = "glock19",
	ij600 = "toz106_m1",
	l115 = "awsm",
	lax410s = "mts255",
	m1911chic = "grizzly",
	m1928 = "thompson1921",
	m3super90 = "mp133",
	mac11 = "mac10",
	mossberg500 = "remington870",
	mp5 = "mp5a3",
	rk95 = "ak103",
	rpk = "rpk16",
	saigasemi545 = "sks_545",
	sg552 = "sg550",
	sten = "uzi_micro",
	sterling = "uzi_mini",
	striker = "protecta",
	svu = "svu_a",
}

local SUPERSEDED_IDS = {
	l85a2 = "famas",
	mp5k_auto = "uzi",
	mts255_3 = "mts255",
	sks_10 = "sks_545",
	rem870ae = "remington870",
	sks_20 = "sks",
	sks_762 = "sks",
	sr25 = "m14",
	toz106_410 = "toz106",
}

-- Earlier IDs and merged items that no longer have a separate workshop slot.
local INTERIM_IDS = {
	deagle44 = "taurusragingbull",
	gamma_knife1 = "knife1",
	gamma_knife2 = "knife2",
	gamma_knife3 = "knife3",
	gamma_knife4 = "knife4",
	beretta_m9a3 = "m9a3",
	grizzly_winmag = "grizzly",
	m4a1_burst = "m16a4",
	winchester1300 = "toz194",
	an94_n = "an94",
	f2000_competitor = "f2000",
	g36c_specop = "g36c",
	glock17_bruder = "glock17",
	glock19_hornet = "glock19",
	l85a2_25 = "famas",
	lax410 = "mts255",
	m4a1_siber = "hk416",
	mts255_4 = "mts255",
	mp27 = "toz106",
	remington870_field = "remington870",
	sa58_aus = "sa58",
	saiga12_nerd = "saiga12",
	saigasemi = "sks",
	sks_molot = "sks",
	toz106_m1_410 = "toz106_m1",
	weapon_barrel_deagle44 = "weapon_barrel_taurusragingbull",
	weapon_barrel_lax410 = "weapon_barrel_lax410s",
	weapon_barrel_mp27 = "weapon_barrel_toz106",
	weapon_barrel_rem870ae = "weapon_barrel_mossberg500",
	weapon_barrel_saigasemi = "weapon_barrel_sks",
	weapon_receiver_deagle44 = "weapon_receiver_taurusragingbull",
	weapon_receiver_lax410 = "weapon_receiver_lax410s",
	weapon_receiver_mp27 = "weapon_receiver_toz106",
	weapon_receiver_rem870ae = "weapon_receiver_mossberg500",
	weapon_receiver_saigasemi = "weapon_receiver_sks",
	-- Old guns still on their master models, merged into their GAMMA/ZONA equivalent with their workshop
	-- parts (2026-12-10).
	-- The old MP18 already uses the surviving item's ID.
	obrez = "zona_obrez",
	ptrs = "m82a2",
	ruger1022 = "zona_saiga9",
	stoegerdd = "mp43_long",
	stoegerddshort = "mp43",
	tkpd = "zona_ak50",
	weapon_barrel_mp18 = "weapon_barrel_zona_mp18",
	weapon_barrel_obrez = "weapon_barrel_zona_eft_obrez",
	weapon_barrel_ptrs = "weapon_barrel_zona_m82a2",
	weapon_barrel_ruger1022 = "weapon_barrel_zona_eft_saiga9",
	weapon_barrel_stoegerdd = "weapon_barrel_zona_mp43_long",
	weapon_barrel_stoegerddshort = "weapon_barrel_zona_mp43",
	weapon_barrel_tkpd = "weapon_barrel_zona_eft_ak50",
	weapon_receiver_mp18 = "weapon_receiver_zona_mp18",
	weapon_receiver_obrez = "weapon_receiver_zona_eft_obrez",
	weapon_receiver_ptrs = "weapon_receiver_zona_m82a2",
	weapon_receiver_ruger1022 = "weapon_receiver_zona_eft_saiga9",
	weapon_receiver_stoegerdd = "weapon_receiver_zona_mp43_long",
	weapon_receiver_stoegerddshort = "weapon_receiver_zona_mp43",
	weapon_receiver_tkpd = "weapon_receiver_zona_eft_ak50",
}

local AMMO_RENAMES = {
	["45acp41"] = "20x70",
	gamma_300winmag = "338lapua",
	gamma_300winmagap = "338lapuaap",
	gamma_300winmaghp = "338lapuahp",
	-- The PTRS and the ZONA .50 BMG rifles share 12.7x99 (2026-12-10); 14.5x114 is retired.
	["145x114"] = "127x99",
	["145x114ap"] = "127x99ap",
	["145x114hp"] = "127x99hp",
}

-- Retired GAMMA catalogue items use the representative with the same ammo and firing behavior.
local CATALOGUE_RENAMES = {
	gamma_abakan = "an94",
	gamma_ace21 = "gamma_ace52",
	gamma_adar2_15 = "rugermini14",
	gamma_aek_camo = "aek971",
	gamma_aek_duty = "aek971",
	gamma_ak104 = "zona_ak104",
	gamma_ak12_custom = "ak12",
	gamma_ak12_custom_556x45 = "gamma_ak12_m1_556x45",
	gamma_ak74 = "ak74",
	gamma_ak74_n = "ak74",
	gamma_ak74_n_556x45 = "gamma_ak74_556x45",
	gamma_ak74m_camo = "gamma_ak74m",
	gamma_ak74m_camo_556x45 = "gamma_ak74m_556x45",
	gamma_ak74u = "aks74u",
	gamma_akm_bas = "zona_akm",
	gamma_akms_bas = "zona_akms",
	gamma_aps_bas = "stechaps",
	gamma_beretta = "m9a3",
	gamma_beretta_alt = "m9a3",
	gamma_beretta_alt_9x18 = "gamma_beretta_9x18",
	gamma_beretta_modern = "m9a3",
	gamma_bizon = "pp19",
	gamma_colt1911 = "m1911",
	gamma_colt1911_duty = "m1911",
	gamma_colt1911_duty_full_auto = "gamma_colt1911_full_auto",
	gamma_colt1911_n = "m1911",
	gamma_colt1911_n_full_auto = "gamma_colt1911_full_auto",
	gamma_dvl10_m1 = "trg42",
	gamma_eft_rsh12_lazup_pl15 = "zona_eft_rsh12",
	gamma_fal_sa58_osw = "sa58",
	gamma_fn57 = "fiveseven",
	gamma_fort17 = "fort17",
	gamma_fort_9x19 = "gamma_fort17_9x19",
	gamma_fort_snag = "fort17",
	gamma_fort_snag_9x19 = "gamma_fort17_9x19",
	gamma_g36k_rwap = "gamma_g36ka4_rwap",
	gamma_grot_short_tan = "zona_grot_short",
	gamma_gsh18 = "fort17",
	gamma_gsh18_9x19 = "gamma_fort17_9x19",
	gamma_gsh18_custom = "fort17",
	gamma_gsh18_custom_9x19 = "gamma_fort17_9x19",
	gamma_hpsa = "brhp",
	gamma_ithacam37_mag = "ithaca37",
	gamma_k98 = "sako85",
	gamma_l85 = "l85",
	gamma_l85_m1 = "l85",
	gamma_l85_m2 = "l85",
	gamma_l85_m3 = "l85",
	gamma_l85_modern = "l85",
	gamma_lr300 = "lr300",
	gamma_lr300_camo = "lr300",
	gamma_m16 = "m16a4",
	gamma_m98b = "barrettm98b",
	gamma_mosin = "mosin",
	gamma_mp153 = "mp153",
	gamma_mp412 = "mp412",
	gamma_mp5_kurtz = "mp5k",
	gamma_mp9 = "mp9a1",
	gamma_pb = "rugermk3",
	gamma_pb_bas = "rugermk3",
	gamma_pb_bas_custom = "rugermk3",
	gamma_pkm = "pkm",
	gamma_pkp = "gamma_pkp_siber",
	gamma_pl15 = "gamma_pl15_tan",
	gamma_pl15_lazup_pl15 = "gamma_pl15_tan",
	gamma_pl15_lazup_pl15_full_auto = "gamma_pl15_full_auto",
	gamma_pl15_pl15_scolaz = "gamma_pl15_tan",
	gamma_pl15_pl15_scolaz_full_auto = "gamma_pl15_full_auto",
	gamma_pl15_tan_full_auto = "gamma_pl15_full_auto",
	gamma_pl15_tan_lazup_pl15 = "gamma_pl15_tan",
	gamma_pl15_tan_lazup_pl15_full_auto = "gamma_pl15_full_auto",
	gamma_pl15_tan_pl15_scolaz = "gamma_pl15_tan",
	gamma_pl15_tan_pl15_scolaz_full_auto = "gamma_pl15_full_auto",
	gamma_pm = "makarov",
	gamma_pm_9x19 = "gamma_pm_custom_9x19",
	gamma_pm_actor = "makarov",
	gamma_pm_actor_9x19 = "gamma_pm_custom_9x19",
	gamma_pm_bas = "makarov",
	gamma_pm_bas_9x19 = "gamma_pm_custom_9x19",
	gamma_pm_bas_actor = "makarov",
	gamma_pm_bas_actor_9x19 = "gamma_pm_custom_9x19",
	gamma_pm_bas_custom = "makarov",
	gamma_pm_bas_custom_9x19 = "gamma_pm_custom_9x19",
	gamma_pm_custom = "makarov",
	gamma_pm_custom_lazup_pl15 = "makarov",
	gamma_pm_custom_lazup_pl15_9x19 = "gamma_pm_custom_9x19",
	gamma_ppsh41 = "ppsh",
	gamma_saiga12s = "saiga12s",
	gamma_scar_new = "gamma_scar_siber",
	gamma_scar_siber_black = "gamma_scar_siber",
	gamma_scar_siber_m1 = "gamma_scar_siber",
	gamma_scar_siber_m1_black = "gamma_scar_siber",
	gamma_scar_siber_m2 = "gamma_scar_siber",
	gamma_sig220 = "gamma_sig220_n",
	gamma_sig220_n_u2p2g0r = "gamma_sig220_u2p2g0r",
	gamma_sig220_n_upg220 = "gamma_sig220_n",
	gamma_sig220_upg220 = "gamma_sig220_n",
	gamma_sig226 = "brhp",
	gamma_sig226_226sig_kit = "brhp",
	gamma_sig550_camo = "sg550",
	gamma_sig552 = "sg550",
	gamma_spas12_custom = "gamma_spas12",
	gamma_spas12_nimble = "gamma_spas12",
	gamma_sr2_veresk = "sr2",
	gamma_sv98 = "sv98",
	gamma_svd_m1 = "svd",
	gamma_svt40 = "svt40",
	gamma_svu_alt = "zona_svu",
	gamma_toz34_obrez = "toz34short",
	gamma_tt33 = "tokarev",
	gamma_tt33_lazup_pl15 = "tokarev",
	gamma_tt33_modern = "tokarev",
	gamma_tt33_modern_tt_upgr_kit = "tokarev",
	gamma_ump45 = "gamma_ump45_custom",
	gamma_usas12 = "gamma_raptr",
	gamma_val = "asval",
	gamma_val_modern = "asval",
	gamma_val_tac = "asval",
	gamma_vintorez = "vss",
	gamma_vintorez_m2 = "zona_vintorez_m1",
	gamma_vintorez_n1_full_auto = "vss",
	gamma_vityaz = "pp1901vityaz",
	gamma_vssk = "vssk",
	gamma_vz61_alt = "gamma_vz61",
	gamma_walther = "p99",
	gamma_walther_mod9 = "p99",
	gamma_walther_p99 = "p99",
	gamma_walther_p99_mod9 = "p99",
	gamma_winchester1873 = "winchester1873",
	gamma_wpn_9a91 = "9a91",
}

-- One item per gun (weapon unification phase 4, 2026-12-11): the GAMMA, ZONA and older items of a gun
-- that another item of the same gun replaces, and their workshop parts.
local SHARED_GUN_IDS = {
	adar = "rugermini14",
	gamma_aek = "aek971",
	gamma_ak = "zona_ak",
	gamma_ak104_alfa = "zona_ak104",
	gamma_ak105 = "zona_ak105",
	gamma_ak12_m1 = "ak12",
	gamma_ak5c_isg = "zona_ak5c_isg",
	gamma_ak74u_isg = "zona_ak74u_isg",
	gamma_akm = "zona_akm",
	gamma_akms = "zona_akms",
	gamma_aks = "zona_aks",
	gamma_aks74_new = "ak74",
	gamma_aks74_new_556x45 = "gamma_ak74_556x45",
	gamma_aps = "stechaps",
	gamma_aug = "aug",
	gamma_aug_a3_bas = "zona_aug_a3_bas",
	gamma_beretta_camo = "zona_beretta_camo",
	gamma_bm16 = "toz66short",
	gamma_bm16_full = "toz66",
	gamma_cz75 = "zona_cz75",
	gamma_cz75_auto = "zona_cz75_auto",
	gamma_eft_rsh12 = "zona_eft_rsh12",
	gamma_fal_aus = "g3a3",
	gamma_fnp45 = "zona_fnp45",
	gamma_grot = "zona_grot",
	gamma_grot_short = "zona_grot_short",
	gamma_ithacam37_trench = "zona_ithacam37_trench",
	gamma_k98_mod = "gamma_k98_mauser_kit",
	gamma_k98_mod_silen98 = "gamma_k98_mauser_kit",
	gamma_kiparis = "kiparis",
	gamma_kiparis_9x19 = "mp34",
	gamma_kiparis_ots2_upgr_kit = "zona_kiparis_saw",
	gamma_ks23_kaban_kab_up = "zona_ks23_kaban_kab_up",
	gamma_ks23_vorkuta = "zona_ks23_vorkuta",
	gamma_m4 = "zona_m4",
	gamma_mp443 = "zona_mp443",
	gamma_p90 = "p90",
	gamma_pkm_siber = "pkm",
	gamma_pp2000 = "pp2000",
	gamma_ppsh41_rednew = "ppsh",
	gamma_ppsh41_woodnew = "ppsh",
	gamma_remington700 = "zona_remington700_bas",
	gamma_remington700_magpul_pro = "zona_remington700_bas_magpul_pro",
	gamma_rpk = "zona_rpk",
	gamma_sig550_sniper = "sg550",
	gamma_sks = "sks",
	gamma_sks_762x54r = "gamma_sks_b_762x54r",
	gamma_sr25 = "zona_sr25",
	gamma_svd = "zona_eft_svd",
	gamma_svd_nimble = "svd",
	gamma_svds = "zona_svds",
	gamma_svu = "zona_svu",
	gamma_toz34 = "toz34",
	gamma_type63 = "zona_type63",
	gamma_vepr = "saiga12",
	gamma_vihr = "sr3m",
	gamma_vintorez_full_auto = "vss",
	gamma_vintorez_m1 = "zona_vintorez_m1",
	gamma_vintorez_n1 = "vss",
	gamma_vintorez_nimble = "vss",
	gamma_vintorez_nimble_full_auto = "vss",
	gamma_vsk94 = "zona_eft_vsk94",
	zona_abakan_n = "an94",
	zona_adar2_15 = "rugermini14",
	zona_aek = "aek971",
	zona_ak101 = "gamma_ak101",
	zona_ak103 = "ak103",
	zona_ak12_m1 = "ak12",
	zona_ak5c_bas = "gamma_ak5c_bas",
	zona_ak5c_bas_5c_tik = "gamma_ak5c_bas_5c_tik",
	zona_ak74 = "ak74",
	zona_ak74_isg = "gamma_ak74_isg",
	zona_ak74m = "gamma_ak74m",
	zona_ak74m_beard = "gamma_ak74m_beard",
	zona_ak74u = "aks74u",
	zona_akm_isg = "gamma_akm_isg",
	zona_ar15_freedom = "gamma_ar15_freedom",
	zona_aug_a1_bas = "aug",
	zona_benelli_m1014 = "gamma_benelli_m1014",
	zona_beretta_alt = "zona_beretta",
	zona_bizon = "pp19",
	zona_bm16 = "toz66short",
	zona_bm16_full = "toz66",
	zona_colt1911 = "m1911",
	zona_colt1911_merc = "gamma_m45a1",
	zona_dtmdr_black = "gamma_dtmdr_black",
	zona_dtmdr_black_sup = "gamma_dtmdr_black_sup",
	zona_dvl10 = "gamma_dvl10",
	zona_dvl10_m1 = "trg42",
	zona_eft_9a91 = "9a91",
	zona_eft_aa12 = "zona_eft_aa12_tan",
	zona_eft_m9a3 = "m9a3",
	zona_eft_m9a3_black = "m9a3",
	zona_eft_mosin = "mosin",
	zona_eft_pm = "makarov",
	zona_eft_sv98 = "sv98",
	zona_eft_trg = "zona_eft_trg_black",
	zona_eft_tt33 = "tokarev",
	zona_eft_tt33_gold = "tokarev",
	zona_eft_val = "asval",
	zona_eft_vihr = "sr3m",
	zona_eft_vintorez = "vss",
	zona_fal_aus = "g3a3",
	zona_fn57 = "fiveseven",
	zona_fnp45_custom = "zona_fnp45",
	zona_fnx45 = "zona_fnx45_alt",
	zona_fort17 = "fort17",
	zona_gauss = "gamma_gauss",
	zona_glock = "gamma_glock",
	zona_glock17_m1 = "glock17",
	zona_glock_custom = "gamma_glock_custom",
	zona_gsh18_custom = "zona_gsh18",
	zona_howa20 = "gamma_howa20",
	zona_ithacam37_mag = "ithaca37",
	zona_k98_mod = "gamma_k98_mauser_kit",
	zona_k98_mod_silen98 = "gamma_k98_mauser_kit",
	zona_kiparis = "kiparis",
	zona_korth = "gamma_korth",
	zona_ks23 = "gamma_ks23",
	zona_ks23_23_up = "gamma_ks23_23_up",
	zona_ks23_kaban = "gamma_ks23_kaban",
	zona_l85_m2 = "l85",
	zona_m1a_ebr = "m14",
	zona_m3super90kromo = "zona_m3super90blk",
	zona_m4_ru556 = "gamma_m4_ru556",
	zona_m4a1 = "lr300",
	zona_mk47 = "gamma_mk47",
	zona_mp133 = "mp133",
	zona_mp153_bas = "mp153",
	zona_mp412 = "mp412",
	zona_mp5_black = "mp5a3",
	zona_mp5_tan = "mp5a3",
	zona_oc33 = "gamma_oc33",
	zona_olympia_camo = "zona_olympia",
	zona_pb_bas_custom = "zona_pb_bas",
	zona_pkm_siber = "pkm",
	zona_pkm_zenit_siber = "gamma_pkm_zenit_siber",
	zona_pl15_tan = "zona_pl15",
	zona_pmm_bas = "gamma_pmm_bas",
	zona_ppsh_bas = "ppsh",
	zona_rpg7 = "gamma_rpg7",
	zona_rpk74 = "gamma_rpk74",
	zona_rpk74_16 = "rpk16",
	zona_shiv = "obrezmalfunction",
	zona_sig220 = "gamma_sig220_n",
	zona_sig226 = "brhp",
	zona_sig550_siber = "sg550",
	zona_sks = "sks",
	zona_sks_modern = "gamma_sks_molot",
	zona_sks_molot = "gamma_sks_molot",
	zona_sks_tac = "gamma_sks_tac",
	zona_spas12 = "gamma_spas12",
	zona_spas12_custom = "gamma_spas12",
	zona_spas12_nimble = "gamma_spas12",
	zona_sr1m = "gamma_sr1m",
	zona_sr1m_gurza_up = "gamma_sr1m_gurza_up",
	zona_sr1m_sr1upgr1 = "gamma_sr1m_sr1upgr1",
	zona_sr2_m1 = "gamma_sr2_m1",
	zona_sr2_veresk = "sr2",
	zona_sr2_veresk_sr2_upkit = "gamma_sr2_veresk_sr2_upkit",
	zona_svd_m1 = "svd",
	zona_svds_pmc = "gamma_svds_pmc",
	zona_svt40 = "svt40",
	zona_svu_alt = "zona_svu",
	zona_svu_nimble = "svu_a",
	zona_toz106 = "toz106",
	zona_toz106_m1 = "toz106_m1",
	zona_toz34 = "toz34",
	zona_toz34_obrez = "toz34short",
	zona_usp_nimble = "gamma_usp",
	zona_uzi = "uzi",
	zona_uzi_micro = "uzi_micro",
	zona_uzi_mini = "uzi_mini",
	zona_vityaz = "pp1901vityaz",
	zona_vssk = "vssk",
	zona_walther = "p99",
	zona_walther_custom = "p99",
	zona_wincheaster1300 = "toz194",
	zona_wincheaster1300_trapper = "toz194",
}

-- Finish variants folded into their gun. A copy records its old ID as cotzFinish for the gun's skins.
local FINISHES = {
	gamma_ak5c_isg = true,
	gamma_ak74u_isg = true,
	gamma_aks74_new = true,
	gamma_beretta_camo = true,
	gamma_bm16 = true,
	gamma_bm16_full = true,
	gamma_cz75 = true,
	gamma_fnp45 = true,
	gamma_grot_short = true,
	gamma_ithacam37_trench = true,
	gamma_k98_mod = true,
	gamma_k98_mod_silen98 = true,
	gamma_kiparis = true,
	gamma_kiparis_ots2_upgr_kit = true,
	gamma_ks23_vorkuta = true,
	gamma_remington700 = true,
	gamma_sig550_sniper = true,
	gamma_svu = true,
	gamma_vintorez_m1 = true,
	zona_abakan_n = true,
	zona_ar15_freedom = true,
	zona_benelli_m1014 = true,
	zona_beretta_alt = true,
	zona_bizon = true,
	zona_dtmdr_black = true,
	zona_eft_aa12 = true,
	zona_eft_trg = true,
	zona_fnp45_custom = true,
	zona_fnx45 = true,
	zona_glock_custom = true,
	zona_gsh18_custom = true,
	zona_ks23 = true,
	zona_ks23_23_up = true,
	zona_m3super90kromo = true,
	zona_mp5_black = true,
	zona_olympia_camo = true,
	zona_pmm_bas = true,
	zona_sks = true,
	zona_sks_modern = true,
	zona_sks_tac = true,
	zona_spas12 = true,
	zona_spas12_custom = true,
	zona_spas12_nimble = true,
	zona_sr2_veresk = true,
	zona_svu_alt = true,
	zona_toz106_m1 = true,
	zona_usp_nimble = true,
	zona_uzi = true,
	zona_uzi_mini = true,
}

local SMALLER_MAGAZINES = {
	gamma_adar2_15 = true,
	gamma_ak12_custom = true,
	gamma_ak12_custom_556x45 = true,
	gamma_sig220_n_upg220 = true,
	gamma_sig220_upg220 = true,
	gamma_tt33_modern_tt_upgr_kit = true,
	gamma_beretta_camo = true,
	gamma_ithacam37_trench = true,
	gamma_vintorez_m1 = true,
	zona_glock = true,
	zona_sig220 = true,
	zona_usp_nimble = true,
}

-- Renamed guns of another calibre: their stored rounds are unloaded as the old calibre on next equip.
local CONVERTED_AMMO = {
	ruger1022 = ".22LR",
	tkpd = "9.3x64MM",
}

local ATTACHMENTS = include("cotz/attachment_registry.lua")
local ITEM_SLUG_RENAMES = {
	gamma_desert_eagle_nimble = "desert_eagle_nimble",
	zona_eft_ak50 = "zona_ak50",
	zona_eft_obrez = "zona_obrez",
	zona_eft_saiga9 = "zona_saiga9",
	zona_m82a2 = "m82a2",
	zona_mp18 = "mp18",
	zona_mp43 = "mp43",
	zona_mp43_long = "mp43_long",
	grizzly_full_auto = "gamma_grizzly_full_auto",
	knife5 = "gamma_knife5",
	knife6 = "gamma_knife6",
	knife7 = "gamma_knife7",
	knife8 = "gamma_knife8",
	pb = "zona_pb_eft",
	zona_eft_pb = "zona_pb_eft",
}

local RENAME_TABLES = {
	ITEM_SLUG_RENAMES, SUPERSEDED_IDS, INTERIM_IDS, RENAMES, AMMO_RENAMES, CATALOGUE_RENAMES, SHARED_GUN_IDS,
}
local ORIGINAL_IDS = {
	desert_eagle_nimble = "gamma_desert_eagle_nimble",
	zona_ak50 = "zona_eft_ak50",
	zona_obrez = "zona_eft_obrez",
	zona_saiga9 = "zona_eft_saiga9",
	m82a2 = "zona_m82a2",
	mp18 = "zona_mp18",
	mp43 = "zona_mp43",
	mp43_long = "zona_mp43_long",
}
for oldID, newID in pairs(RENAMES) do
	ORIGINAL_IDS[newID] = oldID
end

-- Guns that were removed, and the former M4A1 item that is the M16A4 again. Unlike the renames above, these are
-- converted a single time, so a later item may reuse an old ID. Owned copies of removed guns are bought back
-- instead (see BUYBACKS); this table still covers vendor stock, pending rewards and the dropped-item pool.
-- fromAmmo marks a stored load of a calibre the new gun does not take; clip is set when the new magazine holds
-- fewer rounds than the old one.
local REPLACEMENTS = {
	dp28 = {id = "rpk16", fromAmmo = "7.62x54MMR"},
	kp31 = {id = "skorpion_9x19", clip = 20},
	lugerp08 = {id = "p99"},
	m1917 = {id = "tokarev", fromAmmo = ".45 ACP"},
	m4a1 = {id = "m16a4"},
	mateba = {id = "taurusragingbull"},
	mp40 = {id = "mp34", clip = 20},
	mr96 = {id = "mp412"},
	sw500 = {id = "deagle", fromAmmo = ".500 Magnum"},
	swmodel29 = {id = "taurusragingbull"},
	swr8 = {id = "mp412", clip = 6},
	taurusjudge = {id = "grizzly", fromAmmo = ".45 ACP"},
	w1895 = {id = "winchester1873", fromAmmo = "7.62x54MMR"},
}
local REPLACEMENT_FLAG = "firearmReplacements2026"

-- The removed definitions' prices and calibres, kept to pay owners what Gasket would have paid for them.
local BUYBACKS = {
	dp28 = {price = 35600, ammo = "7.62x54MMR", barrel = 180, receiver = 200},
	kp31 = {price = 9600, ammo = "9x19MM", barrel = 120, receiver = 135},
	lugerp08 = {price = 4250, ammo = "9x19MM", barrel = 60, receiver = 75},
	m1917 = {price = 850, ammo = ".45 ACP", barrel = 40, receiver = 50},
	mateba = {price = 14000, ammo = ".44 Magnum", barrel = 120, receiver = 135},
	mp40 = {price = 7200, ammo = "9x19MM", barrel = 90, receiver = 100},
	mr96 = {price = 8400, ammo = ".357 Magnum", barrel = 90, receiver = 100},
	sw500 = {price = 19000, ammo = ".500 Magnum", barrel = 150, receiver = 170},
	swmodel29 = {price = 12500, ammo = ".44 Magnum", barrel = 120, receiver = 135},
	swr8 = {price = 12000, ammo = ".357 Magnum", barrel = 120, receiver = 135},
	taurusjudge = {price = 6800, ammo = ".45 ACP", barrel = 120, receiver = 135},
	w1895 = {price = 17500, ammo = "7.62x54MMR", barrel = 60, receiver = 75},
}
local BUYBACK_SCALE = 0.3 -- Gasket's buyScale

-- Before the port, the buyback returned these retired optics separately from the gun's value.
local RETIRED_OPTICS = {
	md_rmr = true, md_reflex = true, md_kobra = true, md_microt1 = true, md_eotech = true, md_cmore = true,
	md_aimpoint = true, md_schmidt_shortdot = true, md_acog = true, md_pso1 = true, md_psothermal = true,
	md_nightforce_nxs = true, cw_anomaly_1p29 = true, cw_anomaly_mosin = true,
}
local RETURNED_OPTICS_KEY = "cotzReturnedOptics"

ix.firearmMigration = {}

function ix.firearmMigration.ResolveID(id)
	for _, renames in ipairs(RENAME_TABLES) do
		if renames[id] then return renames[id] end
	end

	return ATTACHMENTS.itemAliases[id] or id
end

function ix.firearmMigration.OriginalID(id)
	return ORIGINAL_IDS[id] or id
end

-- The weapon part IDs of each removed gun, pointed at the parts of its replacement.
local function replacementFor(id)
	local entry = REPLACEMENTS[id]
	if entry then return entry.id, entry end

	local prefix, weaponID = string.match(id, "^(weapon_%a+_)(.+)$")
	-- The former M4A1's parts already carry the M16A4 ID.
	if prefix and REPLACEMENTS[weaponID] and weaponID ~= "m4a1" then
		return prefix .. ix.firearmMigration.OriginalID(REPLACEMENTS[weaponID].id)
	end
end

-- Recover the specific sight a gun port fitted. An unsupported mount remains available for detaching.
function ix.firearmMigration.ConvertAttachments(uniqueID, data, formerID)
	if not data or not data.attachments then return false end

	local changed = false
	local item = ix.item.list[uniqueID]
	local formerClass = ATTACHMENTS.legacyWeaponItems[formerID or uniqueID]
	local aliases = ATTACHMENTS.weaponAliases[formerClass or (item and item.class) or ATTACHMENTS.weaponItems[uniqueID]]
	for index, id in ipairs(data.attachments) do
		local replacement = aliases and aliases[id] or ATTACHMENTS.attachmentAliases[id]
		if replacement then
			data.attachments[index] = replacement
			changed = true
		end
	end

	return changed
end

-- Returns the replacement ID and updates the saved instance data for its ammunition, or nothing.
function ix.firearmMigration.Replace(id, data)
	local replacement, entry = replacementFor(id)
	if not replacement then return end

	local rounds = tonumber(data and data.ammo) or 0
	if entry and rounds > 0 then
		if entry.fromAmmo then
			data.convertedFromAmmo = entry.fromAmmo
		end
		if entry.clip and rounds > entry.clip then
			data.limitStoredAmmo = true
		end
	end

	return replacement
end

function ix.firearmMigration.RemapKeys(rows)
	local changed = false
	for _, renames in ipairs(RENAME_TABLES) do
		for oldID, newID in pairs(renames) do
			if rows[oldID] ~= nil then
				if rows[newID] == nil then
					rows[newID] = rows[oldID]
				end
				rows[oldID] = nil
				changed = true
			end
		end
	end
	for oldID, newID in SortedPairs(ATTACHMENTS.itemAliases) do
		if rows[oldID] ~= nil then
			if rows[newID] == nil then
				rows[newID] = rows[oldID]
			end
			rows[oldID] = nil
			changed = true
		end
	end

	return changed
end

if SERVER then
	local function resolveSavedItem(id, data)
		if SMALLER_MAGAZINES[id] and (tonumber(data and data.ammo) or 0) > 0 then
			data.limitStoredAmmo = true
		end
		if CONVERTED_AMMO[id] and (tonumber(data and data.ammo) or 0) > 0 then
			data.convertedFromAmmo = CONVERTED_AMMO[id]
		end
		if FINISHES[id] and data then
			data.cotzFinish = id
		end

		return ix.firearmMigration.ResolveID(id)
	end

	local function remapRewards(rewards, replaceRemoved)
		local changed = false
		for _, reward in ipairs(rewards or {}) do
			if FINISHES[reward.item] and not reward.data then reward.data = {} end
			local replacement = resolveSavedItem(reward.item, reward.data)
			if replaceRemoved then
				replacement = ix.firearmMigration.Replace(replacement, reward.data) or replacement
			end
			changed = ix.firearmMigration.ConvertAttachments(replacement, reward.data, reward.item) or changed
			if replacement ~= reward.item then
				reward.item = replacement
				changed = true
			end
		end

		return changed
	end

	local function reconcileMTS255Loadout(character)
		local inventory = character:GetInventory()
		if not inventory then return end

		local equipped, sidearm = {}, nil
		for _, item in pairs(inventory:GetItems(true)) do
			if item.weaponCategory == "secondary" and item:GetData("equip") then
				if item.uniqueID == "mts255" then
					equipped[#equipped + 1] = item
					if not sidearm or (sidearm.uniqueID == "mts255" and item.id < sidearm.id) then
						sidearm = item
					end
				else
					sidearm = item
				end
			end
		end
		for _, item in ipairs(equipped) do
			if item ~= sidearm then
				item:SetData("equip", false)
			end
		end
	end

	local function replaceStockKeys(rows)
		local replacements = {}
		for id in pairs(rows) do
			replacements[id] = replacementFor(id)
		end
		for oldID, newID in pairs(replacements) do
			if rows[newID] == nil then
				rows[newID] = rows[oldID]
			end
			rows[oldID] = nil
		end

		return next(replacements) ~= nil
	end

	function ix.firearmMigration.MigrateCharacter(character)
		reconcileMTS255Loadout(character)
		local replaceRemoved = not character:GetData(REPLACEMENT_FLAG)

		local stock = table.Copy(character:GetVendorStock())
		local stockChanged = false
		for _, rows in pairs(stock) do
			if ix.firearmMigration.RemapKeys(rows) then
				stockChanged = true
			end
			if replaceRemoved and replaceStockKeys(rows) then
				stockChanged = true
			end
		end
		if stockChanged then
			character:SetVendorStock(stock)
		end

		local offers = table.Copy(character:GetData("taskRewardOffers", {}) or {})
		local offersChanged = false
		for _, offer in pairs(offers) do
			for _, choice in ipairs(offer.choices or {}) do
				if remapRewards(choice.items, replaceRemoved) then
					offersChanged = true
				end
			end
		end
		if offersChanged then
			character:SetData("taskRewardOffers", offers)
		end

		local workshop = character:GetData("weaponWorkshop")
		if workshop and workshop.pending then
			workshop = table.Copy(workshop)
			if remapRewards(workshop.pending, replaceRemoved) then
				character:SetData("weaponWorkshop", workshop)
			end
		end

		local record = ix.progression.GetCharacterProgression(character)
		local progressionChanged = false
		for _, line in pairs(record.lines) do
			if remapRewards(line.pendingRewards, replaceRemoved) then
				progressionChanged = true
			end
		end
		if progressionChanged then
			ix.progression.SetCharacterProgression(character, record)
		end

		if replaceRemoved then
			character:SetData(REPLACEMENT_FLAG, true)
		end
	end

	-- The dropped-item pool is saved per map, so its one-time conversion is flagged per map too.
	function ix.firearmMigration.MigrateDroppedItems(items)
		local replaceRemoved = not ix.data.Get(REPLACEMENT_FLAG)
		for _, item in ipairs(items) do
			local formerID = item[1]
			if FINISHES[formerID] and not item[2] then item[2] = {} end
			item[1] = resolveSavedItem(formerID, item[2])
			if replaceRemoved then
				item[2] = item[2] or {}
				item[1] = ix.firearmMigration.Replace(item[1], item[2]) or item[1]
			end
			ix.firearmMigration.ConvertAttachments(item[1], item[2], formerID)
		end
		if replaceRemoved then
			ix.data.Set(REPLACEMENT_FLAG, true)
		end
	end

	local function itemPrice(uniqueID)
		local item = uniqueID and ix.item.list[uniqueID]

		return item and item.price or 0
	end

	local function loadedAmmoValue(data, calibre)
		local rounds = tonumber(data.ammo) or 0
		if rounds <= 0 then return 0 end

		if data.ammoRechamber then
			calibre = data.ammoRechamber.ammotypeName
		end
		local subtype = string.upper(data.ammoType or "")
		local alternate = ix.weapontables.ammosubtypes and ix.weapontables.ammosubtypes[subtype]
		if alternate and alternate.ammo and calibre == alternate.baseAmmo then
			calibre = alternate.ammo
			subtype = ""
		end

		local ammoType = ix.weapontables.ammotypes[(string.gsub(calibre, " %-%w+%-$", ""))]
		if not ammoType then return 0 end

		local box = ix.item.list[ammoType.uID .. string.lower(subtype)] or ix.item.list[ammoType.uID]
		if not box then return 0 end

		return box.price * rounds / box.ammoAmount
	end

	-- What Gasket would pay for a removed gun or one of its parts, or nothing for any other item.
	-- Loaded rounds and fitted suppressors leave with the gun, so they are paid for at the same rate.
	function ix.firearmMigration.BuybackValue(id, data)
		local kind, weaponID = string.match(id, "^weapon_(%a+)_(.+)$")
		local buyback = BUYBACKS[weaponID or id]
		if not buyback then return end

		if kind then
			return buyback[kind] and math.floor(buyback[kind] * BUYBACK_SCALE)
		end

		local condition = math.Clamp(data.durability or 100, 5, 100) / 100
		local total = math.floor(buyback.price * condition * BUYBACK_SCALE)
		for _, attachmentID in ipairs(data.attachments or {}) do
			-- Retired optics have no definition any more; their replacements are handed back instead.
			local canonical = ATTACHMENTS.attachmentAliases[attachmentID] or attachmentID
			local attachment = not RETIRED_OPTICS[attachmentID] and ix.weapontables.attachments[canonical]
			total = total + math.floor(itemPrice(attachment and attachment.uID) * BUYBACK_SCALE)
		end

		return total + math.floor(loadedAmmoValue(data, buyback.ammo) * BUYBACK_SCALE)
	end

	-- The inventory's owner, or for shared storage and the floor, the last character to handle the item.
	local function rowOwner(row)
		local inventoryOwner = tonumber(row.inventory_owner)
		if inventoryOwner and inventoryOwner > 0 then return inventoryOwner end

		local itemOwner = tonumber(row.character_id)
		if itemOwner and itemOwner > 0 then return itemOwner end
	end

	local function buyBackRow(row, owner, value)
		mysql:RawQuery(string.format("UPDATE ix_characters SET money = COALESCE(money, 0) + %d WHERE id = %d",
			value, owner))

		local query = mysql:Delete("ix_items")
			query:Where("item_id", row.item_id)
		query:Execute()

		print(string.format("[firearm buyback] character %d paid %d RU for %s (item %s)",
			owner, value, row.unique_id, row.item_id))
	end

	local function owe(owed, owner, id)
		owed[owner] = owed[owner] or {}
		local attachment = ATTACHMENTS.attachments[ATTACHMENTS.attachmentAliases[id]]
		table.insert(owed[owner], attachment.uID)
	end

	local function convertItemRow(row, owed, replaceRemoved)
		local data = util.JSONToTable(row.data or "") or {}
		local owner = rowOwner(row)
		local value = replaceRemoved and ix.firearmMigration.BuybackValue(row.unique_id, data)
		if value then
			if not owner then return end

			for _, id in ipairs(data.attachments or {}) do
				if RETIRED_OPTICS[id] then owe(owed, owner, id) end
			end
			buyBackRow(row, owner, value)

			return
		end

		local uniqueID = ATTACHMENTS.itemAliases[row.unique_id]
			or (replaceRemoved and row.unique_id == "m4a1" and REPLACEMENTS.m4a1.id)
			or row.unique_id
		local formerID = data.cotzLegacyWeaponID
		local dataChanged = ix.firearmMigration.ConvertAttachments(uniqueID, data, formerID)
		if formerID then
			data.cotzLegacyWeaponID = nil
			dataChanged = true
		end
		local footprint = ATTACHMENTS.footprints[row.unique_id]
		if footprint then
			data.cotzAttachmentFootprint = footprint[data.attachmentFootprint and 1 or 2]
			dataChanged = true
		end
		if uniqueID == row.unique_id and not dataChanged then return end

		local query = mysql:Update("ix_items")
			query:Update("unique_id", uniqueID)
		if dataChanged then
				query:Update("data", util.TableToJSON(data))
			end
			query:Where("item_id", row.item_id)
		query:Execute()
	end

	-- Optics are saved on the character row and handed over once its inventory is loaded.
	local function saveOwedOptics(owner, optics)
		local query = mysql:Select("ix_characters")
			query:Select("data")
			query:Where("id", owner)
			query:Callback(function(rows)
				if not rows or not rows[1] then return end

				local data = util.JSONToTable(rows[1].data or "") or {}
				data[RETURNED_OPTICS_KEY] = table.Add(data[RETURNED_OPTICS_KEY] or {}, optics)

				local update = mysql:Update("ix_characters")
					update:Update("data", util.TableToJSON(data))
					update:Where("id", owner)
				update:Execute()
				print(string.format("[firearm buyback] character %d is owed %s", owner, table.concat(optics, ", ")))
			end)
		query:Execute()
	end

	local function convertItemRows(rows, replaceRemoved)
		local owed = {}
		for _, row in ipairs(rows or {}) do
			convertItemRow(row, owed, replaceRemoved)
		end
		for owner, optics in pairs(owed) do
			saveOwedOptics(owner, optics)
		end
		if replaceRemoved then
			ix.data.Set(REPLACEMENT_FLAG .. "Items", true, false, true)
		end
	end

	-- Hands over optics owed from the conversion. Whatever does not fit is tried again on the next load.
	function ix.firearmMigration.ReturnOptics(client, character)
		local optics = character:GetData(RETURNED_OPTICS_KEY)
		if not optics then return end

		local inventory = character:GetInventory()
		local waiting = {}
		for _, uniqueID in ipairs(optics) do
			if not inventory:Add(ix.firearmMigration.ResolveID(uniqueID)) then
				waiting[#waiting + 1] = uniqueID
			end
		end
		character:SetData(RETURNED_OPTICS_KEY, #waiting > 0 and waiting or nil)

		if #waiting > 0 then
			client:Notify("Make room in your inventory and rejoin to collect your remaining optics.")
		else
			client:Notify("Your old optics have been exchanged. The replacements are in your inventory.")
		end
	end

	function ix.firearmMigration.ReplaceRemovedItemRows()
		local replaceRemoved = not ix.data.Get(REPLACEMENT_FLAG .. "Items", false, false, true)
		local ids = {}
		if replaceRemoved then
			ids[#ids + 1] = "'m4a1'"
			for id in SortedPairs(BUYBACKS) do
				ids[#ids + 1] = "'" .. id .. "'"
				ids[#ids + 1] = "'weapon_barrel_" .. id .. "'"
				ids[#ids + 1] = "'weapon_receiver_" .. id .. "'"
			end
		end
		for id in SortedPairs(ATTACHMENTS.itemAliases) do
			ids[#ids + 1] = "'" .. id .. "'"
		end

		mysql:RawQuery("SELECT item_id, unique_id, data, character_id, (SELECT character_id FROM ix_inventories"
			.. " WHERE ix_inventories.inventory_id = ix_items.inventory_id) AS inventory_owner FROM ix_items"
			.. " WHERE unique_id IN (" .. table.concat(ids, ", ") .. ") OR data LIKE '%\"attachments\"%'",
			function(rows)
				convertItemRows(rows, replaceRemoved)
			end)
	end

	function Schema:DatabaseConnected()
		-- Helix creates the item table after this hook on fresh SQLite installs.
		if mysql.module == "sqlite" and not sql.TableExists("ix_items") then return end

		local ids, cases, marked = {}, {}, {}
		for _, renames in ipairs(RENAME_TABLES) do
			for oldID, newID in SortedPairs(renames) do
				ids[#ids + 1] = "'" .. oldID .. "'"
				cases[#cases + 1] = "WHEN '" .. oldID .. "' THEN '" .. newID .. "'"
				marked[oldID] = true
			end
		end
		for oldID in SortedPairs(ATTACHMENTS.legacyWeaponItems) do
			if not marked[oldID] then ids[#ids + 1] = "'" .. oldID .. "'" end
			marked[oldID] = true
		end
		local function prefixed(fields)
			local marker = "'{" .. fields .. ",'"
			return mysql.module == "sqlite" and marker .. " || SUBSTR(data, 2)"
				or "CONCAT(" .. marker .. ", SUBSTR(data, 2))"
		end
		-- Write any load, finish and old-fit markers while unique_id still names the former item.
		local object = " AND data LIKE '{\"%'"
		local loaded = " AND data LIKE '%\"ammo\"%'"
		local dataCases = {}
		for oldID in SortedPairs(marked) do
			local row = "WHEN unique_id = '" .. oldID .. "'"
			local finish = FINISHES[oldID] and '\"cotzFinish\":\"' .. oldID .. '\"'
			local fields = {}
			if finish then fields[#fields + 1] = finish end
			if SMALLER_MAGAZINES[oldID] then fields[#fields + 1] = '\"limitStoredAmmo\":true' end
			if CONVERTED_AMMO[oldID] then fields[#fields + 1] = '\"convertedFromAmmo\":\"' .. CONVERTED_AMMO[oldID] .. '\"' end
			local hasLoadMarker = #fields > (finish and 1 or 0)
			local oldClass = ATTACHMENTS.legacyWeaponItems[oldID]
			local aliases = oldClass and ATTACHMENTS.weaponAliases[oldClass]
			if aliases and next(aliases) then
				local matches = {}
				for id in SortedPairs(aliases) do matches[#matches + 1] = "data LIKE '%\"" .. id .. "\"%'" end
				local fitted = " AND data LIKE '%\"attachments\"%' AND (" .. table.concat(matches, " OR ") .. ")"
					.. " AND data NOT LIKE '%\"cotzLegacyWeaponID\"%'"
				local legacy = '\"cotzLegacyWeaponID\":\"' .. oldID .. '\"'
				if hasLoadMarker then
					local combined = table.concat(fields, ",") .. "," .. legacy
					dataCases[#dataCases + 1] = row .. object .. loaded .. fitted .. " THEN " .. prefixed(combined)
				end
				local combined = finish and finish .. "," .. legacy or legacy
				dataCases[#dataCases + 1] = row .. object .. fitted .. " THEN " .. prefixed(combined)
			end
			if hasLoadMarker then
				dataCases[#dataCases + 1] = row .. object .. loaded .. " THEN " .. prefixed(table.concat(fields, ","))
			end
			if finish then
				dataCases[#dataCases + 1] = row .. object .. " THEN " .. prefixed(finish)
				dataCases[#dataCases + 1] = row .. " THEN '{" .. finish .. "}'"
			end
		end
		local dataUpdate = "data = CASE " .. table.concat(dataCases, " ") .. " ELSE data END"
		mysql:RawQuery("UPDATE ix_items SET " .. dataUpdate .. ", unique_id = CASE unique_id " .. table.concat(cases, " ")
			.. " ELSE unique_id END WHERE unique_id IN (" .. table.concat(ids, ", ") .. ")")
		ix.firearmMigration.ReplaceRemovedItemRows()
	end
end

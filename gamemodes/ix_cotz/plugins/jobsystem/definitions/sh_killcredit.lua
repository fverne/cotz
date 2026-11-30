ix.jobs.killCredit = {
	{
		patterns = {"npc_human"},
		triggers = {"groupHumanoidKilled"},
	},
	{
		patterns = {"npc_human_bandit"},
		triggers = {"banditKilled"},
	},
	{
		patterns = {"npc_human_merc"},
		triggers = {"mercKilled"},
	},
	{
		patterns = {"npc_human_mili"},
		triggers = {"miliKilled"},
	},
	{
		patterns = {"npc_mutant"},
		triggers = {"mutantKilled"},
	},
	{
		classes = {
			"npc_mutant_classiczombie",
			"npc_mutant_classiczombie_babka",
			"npc_mutant_classiczombie_radio",
			"npc_mutant_classiczombie_volatile",
		},
		patterns = {"npc_human_z_"},
		triggers = {"zombieKilled", "groupHumanoidKilled"},
	},
	{
		classes = {"npc_mutant_rodent"},
		triggers = {"rodentKilled"},
	},
	{
		classes = {"npc_mutant_karlik"},
		triggers = {"karlikKilled", "groupPsyKilled"},
	},
	{
		classes = {"npc_mutant_snork"},
		triggers = {"snorkKilled", "groupHumanoidKilled"},
	},
	{
		classes = {"npc_mutant_cat"},
		triggers = {"catKilled", "groupPredatorKilled"},
	},
	{
		classes = {"npc_mutant_bloodsucker", "npc_mutant_bloodsucker_swamp"},
		triggers = {"bloodsuckerKilled", "groupPredatorKilled", "groupHumanoidKilled"},
	},
	{
		classes = {"npc_mutant_boar"},
		triggers = {"boarKilled", "groupMeatKilled"},
	},
	{
		classes = {"npc_mutant_burer"},
		triggers = {"burerKilled", "groupHumanoidKilled", "groupPsyKilled"},
	},
	{
		classes = {"npc_mutant_chimera"},
		triggers = {"chimeraKilled"},
	},
	{
		classes = {"npc_mutant_chimera_electro"},
		triggers = {"electrochimeraKilled"},
	},
	{
		classes = {
			"npc_mutant_controller",
			"npc_mutant_controller_swamp",
			"npc_mutant_controller_electro",
			"npc_mutant_controller_fast",
		},
		triggers = {"controllerKilled", "groupHumanoidKilled", "groupPsyKilled"},
	},
	{
		classes = {"npc_mutant_dog"},
		triggers = {"blinddogKilled", "groupCanineKilled"},
	},
	{
		classes = {"npc_mutant_hellhound"},
		triggers = {"hellhoundKilled", "groupCanineKilled"},
	},
	{
		classes = {"npc_mutant_flesh"},
		triggers = {"fleshKilled", "groupMeatKilled"},
	},
	{
		classes = {"npc_mutant_pseudodog"},
		triggers = {"pseudodogKilled", "groupCanineKilled"},
	},
	{
		classes = {"npc_mutant_psydog"},
		triggers = {"psydogKilled", "groupCanineKilled", "groupPsyKilled"},
	},
	{
		classes = {"npc_mutant_pseudogiant_fast", "npc_mutant_pseudogiant_slow"},
		triggers = {"pseudogiantKilled"},
	},
	{
		classes = {"npc_mutant_izlom"},
		triggers = {"izlomKilled", "groupHumanoidKilled"},
	},
	{
		classes = {"npc_mutant_spider", "npc_mutant_spider_huntsman"},
		triggers = {"spiderKilled", "groupPredatorKilled"},
	},
	{
		classes = {"npc_mutant_sprig"},
		triggers = {"sprigKilled", "groupPredatorKilled"},
	},
	{
		classes = {"npc_mutant_tark"},
		triggers = {"tarkKilled", "groupMeatKilled"},
	},
	{
		classes = {"npc_mutant_bear"},
		triggers = {"bearKilled", "groupPredatorKilled"},
	},
	{
		classes = {"npc_mutant_vareshka"},
		triggers = {"vareshkaKilled"},
	},
	{
		classes = {"npc_mutant_skeleton"},
		triggers = {"skeletonKilled"},
	},
	{
		classes = {"npc_mutant_mimic"},
		triggers = {"mimicKilled", "groupPsyKilled"},
	},
	{
		classes = {
			"npc_mutant_poltergeist_fire",
			"npc_mutant_poltergeist_electro",
			"npc_mutant_poltergeist_tele",
		},
		triggers = {"poltergeistKilled", "groupPsyKilled"},
	},
	{
		classes = {
			"npc_mutant_watchman",
			"npc_mutant_watchman_alpha",
			"npc_mutant_watchman_red",
			"npc_mutant_watchman_injured",
			"npc_mutant_watchman_pup",
		},
		triggers = {"groupPredatorKilled"},
	},
	{
		classes = {
			"npc_mutant_lurker",
		},
		triggers = {"groupPredatorKilled"},
	},
	{
		classes = {
			"npc_mutant_nosalis",
			"npc_mutant_nosalis_hunter",
			"npc_mutant_nosalis_radioactive",
			"npc_mutant_nosalis_deformed",
			"npc_mutant_nosalis_novosib",
			"npc_mutant_nosalis_female",
			"npc_mutant_nosalis_rhino",
		},
		triggers = {"groupPredatorKilled"},
	},
	{
		classes = {
			"npc_mutant_darkone",
			"npc_mutant_darkone_guard",
			"npc_mutant_darkone_king",
		},
		triggers = {"groupPsyKilled", "groupHumanoidKilled"},
	},
	{
		classes = {
			"npc_mutant_demon",
			"npc_mutant_demon_devil",
			"npc_mutant_demon_baby",
		},
		triggers = {"groupPredatorKilled"},
	},
	{
		classes = {
			"npc_mutant_spiderbug",
			"npc_mutant_spiderbug_female",
			"npc_mutant_spiderbug_hatchling",
			"npc_mutant_spiderbug_spitter",
			"npc_mutant_spiderbug_electric",
			"npc_mutant_spiderbug_matriarch",
		},
		triggers = {"groupPredatorKilled"},
	},
}

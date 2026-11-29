-- Sources read existing plugin data. Pools can include sources and other pools.
ix.jobs.field.sources = {
	stash = {plugin = "hidestashspawner", key = "stashspawnpoints"},
	event = {plugin = "eventcontroller", key = "eventpoints"},
	anomaly = {plugin = "anomalycontroller", key = "anomalypoints"},
	radiation = {plugin = "radiationcontroller", key = "radiationpoints"},
}

ix.jobs.field.pools = {
	gas = {"anomaly", "radiation"},
	rf = {"event"},
	packages = {"stash"},
}

ix.jobs.field.settings = {
	courier = {cargo = "town_quest_drive"},
	recovery = {sources = {"packages", "rf"}, cargo = "job_recovery_case", searchRadius = 384},
	sensor = {sources = {"gas", "rf"}, cargo = "job_sensor_recorder", recordSeconds = 120,
		leaveDistance = 512, deployDistance = 512},
	triangulation = {sources = {"rf", "packages"}, cargo = "job_signal_transmitter",
		readingCount = 3, readingDistance = 512, bearingAngle = 15},
	deadDrop = {sources = {"packages", "rf"}, destinationSources = {"packages", "rf"},
		cargo = "job_dead_drop_parcel", minRouteDistance = 2048},
	defence = {
		sources = {"rf"}, attackSources = {"rf"}, cargo = "job_research_results",
		minAttackDistance = 512, maxAttackDistance = 4096, maxHeightDifference = 256, maxSpawnPoints = 8,
		defendDistance = 2048, duration = 90, samplerHealth = 250, threatRadius = 160, threatDamage = 8,
		waveInterval = 10, attemptTimeout = 300, retryDelay = 30, playerSafeDistance = 256,
		nodeLinkRadius = 384, localSpawnRadius = 768, stallSeconds = 12, stallProgress = 32, recoveryInterval = 4,
		waveCounts = {2, 3, 3}, defaultThreatBudget = 1000,
		threatBudgets = {
			rp_marsh_cs = 600,
			rp_garbage_cotz = 800,
			rp_waystation = 1000,
			rp_pripyat_remaster = 1200,
		},
		summonOnly = {npc_mutant_psydog_phantom = true},
		mutantWeights = {
			-- npc_mutant_bear = 320,
			npc_mutant_bloodsucker = 160,
			npc_mutant_bloodsucker_swamp = 135,
			npc_mutant_boar = 90,
			npc_mutant_burer = 225,
			npc_mutant_cat = 65,
			npc_mutant_chimera = 300,
			npc_mutant_chimera_electro = 340,
			npc_mutant_chimera_fire = 340,
			npc_mutant_classiczombie = 100,
			npc_mutant_classiczombie_babka = 80,
			npc_mutant_classiczombie_radio = 150,
			npc_mutant_classiczombie_volatile = 185,
			npc_mutant_controller = 250,
			npc_mutant_controller_electro = 320,
			npc_mutant_controller_fast = 275,
			npc_mutant_controller_swamp = 200,
			npc_mutant_dog = 65,
			npc_mutant_flesh = 75,
			npc_mutant_hellhound = 100,
			npc_mutant_izlom = 125,
			-- npc_mutant_karlik = 300,
			-- npc_mutant_mimic = 175,
			-- npc_mutant_poltergeist_electro = 210,
			-- npc_mutant_poltergeist_fire = 210,
			-- npc_mutant_poltergeist_tele = 185,
			npc_mutant_pseudodog = 95,
			npc_mutant_pseudogiant_fast = 400,
			npc_mutant_pseudogiant_slow = 400,
			npc_mutant_psydog = 155,
			npc_mutant_psydog_phantom = 40,
			npc_mutant_rodent = 40,
			-- npc_mutant_skeleton = 80,
			npc_mutant_snork = 120,
			npc_mutant_spider = 150,
			-- npc_mutant_sprig = 95,
			npc_mutant_tark = 130,
			-- npc_mutant_vareshka = 150,
		},
	},
}

ix.jobs.field.spawnDistance = 1024
ix.jobs.field.despawnDistance = 1536
ix.jobs.field.useDistance = 128
ix.jobs.field.actionInterval = 1
ix.jobs.field.updateInterval = 1
ix.jobs.field.maxDefences = 3
ix.jobs.field.defenceSpawnBudget = 2

ix.jobs.field.runtimeSettings = {
	groundUp = 32,
	groundDown = 96,
	groundClearance = 2,
	groundOffset = 32,
	minimumGroundNormal = 0.5,
	deployForwardDistance = 48,
	blockedNotifyInterval = 30,
	pickupTimeout = 30,
	markerSeconds = 30,
	recoveryMarkerDistance = 4096,
	recoveryMarkerMinRadius = 256,
	recoveryMarkerRadiusScale = 4,
	recoveryMarkerOffsetFraction = 0.75,
	recoveryMarkerUpdateInterval = 0.1,
}

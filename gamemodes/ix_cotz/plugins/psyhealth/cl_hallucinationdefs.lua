local PLUGIN = PLUGIN

-- Client-side look of each hallucinated mutant. Entity classes only set their models and attacks on the
-- server, so keep these in step with lua/entities/<class>/init.lua. A mutant added to a map's encounters
-- needs an entry here before it can be hallucinated.

-- attacks: {sequence, seconds until the blow lands}. Optional: skin, scale, speed (units per second),
-- reach (units), chaseSound = {prefix, count}, attackSound = {prefix, count}.

local function Sounds(prefix, count)
	return {prefix = prefix, count = count}
end

local function Zombie(model, voice, chaseCount, attackCount, skin)
	return {
		model = model,
		skin = skin,
		run = "stand_run_0",
		speed = 220,
		attacks = {
			{"stand_attack_0", 0.7}, {"stand_attack_1", 0.7}, {"stand_attack_2", 0.7}, {"stand_attack_3", 0.7},
		},
		chaseSound = Sounds("Stalker." .. voice .. ".Chase", chaseCount),
		attackSound = Sounds("Stalker." .. voice .. ".Hit", attackCount),
	}
end

local function Controller(model, skin)
	return {
		model = model,
		skin = skin,
		run = "stand_run_fwd_0",
		speed = 220,
		attacks = {{"stand_attack_0", 0.8}, {"stand_attack_1", 0.8}},
		attackSound = Sounds("Stalker.Controller.SpecialAttack", 1),
	}
end

local function Chimera()
	return {
		model = "models/monsters/chimera2.mdl",
		run = "stand_run_fwd_0",
		reach = 110,
		attacks = {{"jump_attack_0", 0.6}},
		chaseSound = Sounds("Stalker.Chimera.Idle", 2),
		attackSound = Sounds("Stalker.Chimera.Hit", 3),
	}
end

local function Pseudogiant(model, run, speed)
	return {
		model = model,
		run = run,
		speed = speed,
		reach = 110,
		attacks = {{"stand_attack_0", 0.7}},
		chaseSound = Sounds("Stalker.Pseudogiant.Chase", 4),
		attackSound = Sounds("Stalker.Pseudogiant.Melee", 2),
	}
end

local function BlindDog(scale)
	return {
		model = "models/monsters/slep_dog2.mdl",
		scale = scale,
		run = "stand_run_0",
		attacks = {{"stand_attack_0", 0.5}, {"stand_attack_1", 0.6}, {"stand_attack_2", 0.6}},
		chaseSound = Sounds("Stalker.Dog.Idle", 4),
		attackSound = Sounds("Stalker.Dog.Melee", 4),
	}
end

local function Psydog(model)
	return {
		model = model,
		run = "stand_run_0",
		attacks = {{"stand_attack_0", 0.4}},
		chaseSound = Sounds("Stalker.Pseudodog.Chase", 4),
		attackSound = Sounds("Stalker.Pseudodog.Melee", 3),
	}
end

PLUGIN.hallucinationDefs = {
	npc_mutant_bloodsucker = {
		model = "models/monsters/krovosos.mdl",
		run = "stand_run_0",
		attacks = {{"stand_attack_0", 0.8}, {"stand_attack_1", 0.8}},
		chaseSound = Sounds("Stalker.Bloodsucker.Chase", 3),
		attackSound = Sounds("Stalker.Bloodsucker.Hit", 5),
	},
	npc_mutant_boar = {
		model = "models/monsters/boar.mdl",
		run = "stand_run_fwd_0",
		reach = 100,
		attacks = {{"stand_attack_0", 1}, {"stand_attack_1", 0.85}, {"stand_attack_2", 0.65}},
		chaseSound = Sounds("Stalker.Boar.Chase", 2),
		attackSound = Sounds("Stalker.Boar.Melee", 2),
	},
	npc_mutant_burer = {
		model = "models/gsc/s.t.a.l.k.e.r/monsters/burer.mdl",
		run = "S_Run",
		speed = 220,
		attacks = {{"S_Melee", 0.6}},
		chaseSound = Sounds("Stalker.Burer.Idle", 3),
		attackSound = Sounds("Stalker.Burer.Melee", 1),
	},
	npc_mutant_cat = {
		model = "models/monsters/cat.mdl",
		run = "stand_run_fwd_0",
		attacks = {{"stand_attack_0", 0.6}, {"stand_attack_1", 0.35}},
		chaseSound = Sounds("Stalker.Cat.Chase", 2),
		attackSound = Sounds("Stalker.Cat.Melee", 2),
	},
	npc_mutant_chimera = Chimera(),
	npc_mutant_chimera_electro = Chimera(),
	npc_mutant_classiczombie = Zombie("models/monsters/zombie.mdl", "Zombie", 8, 10),
	npc_mutant_classiczombie_babka = Zombie("models/monsters/babka.mdl", "ZombieB", 8, 15),
	npc_mutant_classiczombie_radio = Zombie("models/monsters/zombie2.mdl", "Zombie", 8, 10, 6),
	npc_mutant_classiczombie_volatile = Zombie("models/monsters/zombie3.mdl", "Zombie", 8, 10, 4),
	npc_mutant_controller = Controller("models/monsters/controler.mdl"),
	npc_mutant_controller_electro = Controller("models/monsters/controler_big.mdl", 3),
	npc_mutant_controller_fast = Controller("models/monsters/controler_fast.mdl"),
	npc_mutant_controller_swamp = {
		model = "models/monsters/tibet.mdl",
		run = "run",
		speed = 220,
		attacks = {{"attack_0", 0.8}, {"attack_1", 0.8}},
		attackSound = Sounds("Stalker.Controller.SpecialAttack", 1),
	},
	npc_mutant_dog = BlindDog(),
	npc_mutant_flesh = {
		model = "models/monsters/plot.mdl",
		run = "stand_run_attack_0",
		reach = 95,
		attacks = {{"stand_attack_0", 0.6}, {"stand_attack_1", 0.9}},
		chaseSound = Sounds("Stalker.Flesh.Chase", 3),
		attackSound = Sounds("Stalker.Flesh.Melee", 3),
	},
	npc_mutant_hellhound = BlindDog(1.5),
	npc_mutant_izlom = {
		model = "models/monsters/izlom.mdl",
		run = "stand_run_0",
		speed = 260,
		attacks = {{"stand_attack_0", 1}},
		chaseSound = Sounds("Stalker.Izlom.Chase", 13),
		attackSound = Sounds("Stalker.Izlom.Melee", 4),
	},
	npc_mutant_karlik = {
		model = "models/maver1k_XVII/Stalker/mutants/karlik.mdl",
		-- The model has no locomotion sequence.
		run = "stand_idle_0",
		speed = 220,
		attacks = {{"stand_attack_0", 0.6}},
		chaseSound = Sounds("Stalker.Karlik.Idle", 3),
		attackSound = Sounds("Stalker.Karlik.Melee", 1),
	},
	npc_mutant_pseudodog = Psydog("models/monsters/psydog2.mdl"),
	npc_mutant_pseudogiant_fast = Pseudogiant("models/monsters/gigant.mdl", "stand_run_fwd_0"),
	-- The slow giant only has a walk.
	npc_mutant_pseudogiant_slow = Pseudogiant("models/monsters/gigant3.mdl", "stand_walk_fwd_0", 260),
	npc_mutant_psydog = Psydog("models/monsters/psydog.mdl"),
	npc_mutant_rodent = {
		model = "models/stalkertnb/rodent1.mdl",
		run = "run",
		reach = 60,
		attacks = {{"attack1", 0.6}},
		chaseSound = Sounds("Stalker.Rodent.Chase", 4),
		attackSound = Sounds("Stalker.Rodent.Melee", 4),
	},
	npc_mutant_skeleton = {
		model = "models/monsters/skelet.mdl",
		run = "stand_run_0",
		speed = 220,
		attacks = {
			{"stand_attack_0", 0.7}, {"stand_attack_1", 0.7}, {"stand_attack_2", 0.7}, {"stand_attack_3", 0.7},
		},
		chaseSound = Sounds("Stalker.Zombie.Chase", 8),
		attackSound = Sounds("Stalker.Zombie.Hit", 10),
	},
	npc_mutant_snork = {
		model = "models/monsters/snork2.mdl",
		run = "stand_run_0",
		attacks = {{"stand_attack_0", 0.8}, {"stand_attack_1", 0.5}},
		chaseSound = Sounds("Stalker.Snork.Idle", 3),
		attackSound = Sounds("Stalker.Snork.Melee", 3),
	},
	npc_mutant_spider = {
		model = "models/darkmessiah/spider_regular.mdl",
		run = "Run",
		attacks = {{"attack_4", 0.8}},
		chaseSound = Sounds("Stalker.Spider.Chase", 4),
		attackSound = Sounds("Stalker.Spider.Melee", 3),
	},
	npc_mutant_sprig = {
		model = "models/monsters/zanoza.mdl",
		run = "stand_run_attack_0",
		attacks = {{"stand_attack_0", 0.6}, {"stand_attack_1", 0.8}, {"stand_attack_2", 0.8}},
		chaseSound = Sounds("Stalker.Sprig.Chase", 4),
		attackSound = Sounds("Stalker.Sprig.Melee", 3),
	},
	npc_mutant_tark = {
		model = "models/monsters/tark.mdl",
		run = "stand_run_0",
		attacks = {{"stand_attack_0", 0.8}, {"stand_attack_1", 0.6}},
		chaseSound = Sounds("Stalker.Tark.Chase", 4),
		attackSound = Sounds("Stalker.Tark.Melee", 3),
	},
	npc_mutant_vareshka = {
		model = "models/monsters/vareshka.mdl",
		run = "run",
		attacks = {{"attack_0", 0.8}, {"attack_1", 0.9}},
		chaseSound = Sounds("Stalker.Vareshka.Chase", 4),
		attackSound = Sounds("Stalker.Vareshka.Melee", 4),
	},
}

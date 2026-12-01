-- Hide combining: two hides of the same kind become one hide with stacked effectiveness.
-- Each recipe lists the extra items (and an optional ruble fee) taken alongside the two hides.
-- A hide without its own entry in recipes uses default; set default to nil to allow only listed hides.
PLUGIN.hideCrafting = {
	npc = "'Suture'",
	-- PLACEHOLDER: one Household Glue for every hide until the per-hide recipes are designed.
	-- default = {
	-- 	price = 999999999,
	-- 	items = {
	-- 		{item = "artifact_midas", quantity = 1},
	-- 	},
	-- },
	default = nil,
	recipes = {
		-- hide_boar = {
		-- 	price = 500,
		-- 	items = {
		-- 		{item = "value_glue_2", quantity = 1},
		-- 		{item = "value_nuts", quantity = 3},
		-- 	},
		-- },
	},
}

# Executor: a player, after crafting an upgrade and once when the tab opens (upgrades/root). A crafted upgrade completes the
# steps that lead to it, so nobody sees a finished upgrade behind an open step (also for progress made before 1.7).
execute if entity @s[advancements={le_minions:upgrades/crafted/compactor=true}] run advancement grant @s until le_minions:upgrades/crafted/compactor
execute if entity @s[advancements={le_minions:upgrades/crafted/area_7x7=true}] run advancement grant @s until le_minions:upgrades/crafted/area_7x7
execute if entity @s[advancements={le_minions:upgrades/crafted/pantry=true}] run advancement grant @s until le_minions:upgrades/crafted/pantry
execute if entity @s[advancements={le_minions:upgrades/crafted/smelter=true}] run advancement grant @s until le_minions:upgrades/crafted/smelter
execute if entity @s[advancements={le_minions:upgrades/crafted/fortune=true}] run advancement grant @s until le_minions:upgrades/crafted/fortune
execute if entity @s[advancements={le_minions:upgrades/crafted/silk_touch=true}] run advancement grant @s until le_minions:upgrades/crafted/silk_touch
execute if entity @s[advancements={le_minions:upgrades/crafted/discard_seeds_saplings=true}] run advancement grant @s until le_minions:upgrades/crafted/discard_seeds_saplings
execute if entity @s[advancements={le_minions:upgrades/crafted/full_tree_cut=true}] run advancement grant @s until le_minions:upgrades/crafted/full_tree_cut
execute if entity @s[advancements={le_minions:upgrades/crafted/cooking=true}] run advancement grant @s until le_minions:upgrades/crafted/cooking
execute if entity @s[advancements={le_minions:upgrades/crafted/looting=true}] run advancement grant @s until le_minions:upgrades/crafted/looting
execute if entity @s[advancements={le_minions:upgrades/crafted/fertilizer=true}] run advancement grant @s until le_minions:upgrades/crafted/fertilizer
execute if entity @s[advancements={le_minions:upgrades/crafted/more_mobs=true}] run advancement grant @s until le_minions:upgrades/crafted/more_mobs
execute if entity @s[advancements={le_minions:upgrades/crafted/compactor=true,le_minions:upgrades/crafted/area_7x7=true,le_minions:upgrades/crafted/pantry=true,le_minions:upgrades/crafted/smelter=true,le_minions:upgrades/crafted/fortune=true,le_minions:upgrades/crafted/silk_touch=true,le_minions:upgrades/crafted/discard_seeds_saplings=true,le_minions:upgrades/crafted/full_tree_cut=true,le_minions:upgrades/crafted/cooking=true,le_minions:upgrades/crafted/looting=true,le_minions:upgrades/crafted/more_mobs=true,le_minions:upgrades/crafted/fertilizer=true}] run advancement grant @s only le_minions:upgrades/all

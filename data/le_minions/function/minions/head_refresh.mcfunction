# Executor: Snow minion marker at its own position (minions/schema_gate). Copies the catalog head to the marker
# (used by the menu) and to its own armor stand. Stock, level, upgrades and times are not touched.
data modify entity @s data.leMinions.stats.profile set from storage le_minions:stats 1.snow.profile
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
# A hat chosen by the player stays.
execute unless data entity @s data.leMinions.look.hat as @e[type=armor_stand,tag=leMinions.minion_as,distance=..4] if score @s leMinions.id = #minion_id leMinions.temp run data modify entity @s equipment.head.components."minecraft:profile" set from storage le_minions:stats 1.snow.profile
tag @s add leMinions.ui_dirty

# Executor: the admin player. Arguments: type, material, spawn_egg, time_action (an admin catalog entry).
# Builds the egg in the service shulker (Items[0]) with the level chosen in the menu. Level 1 = same as crafted.
data remove storage le_minions:stats egg_progress
execute if score @s leMinions.admin_level matches 2 run data modify storage le_minions:stats egg_progress set value {level_schema:"1",level:2,xp:0,xp_rem:0}
execute if score @s leMinions.admin_level matches 3 run data modify storage le_minions:stats egg_progress set value {level_schema:"1",level:3,xp:0,xp_rem:0}
execute if score @s leMinions.admin_level matches 4 run data modify storage le_minions:stats egg_progress set value {level_schema:"1",level:4,xp:0,xp_rem:0}
execute if score @s leMinions.admin_level matches 5 run data modify storage le_minions:stats egg_progress set value {level_schema:"1",level:5,xp:0,xp_rem:0}
execute if score @s leMinions.admin_level matches 2 store result storage le_minions:stats egg_progress.xp int 1 run scoreboard players get #xp_2 leMinions.temp
execute if score @s leMinions.admin_level matches 3 store result storage le_minions:stats egg_progress.xp int 1 run scoreboard players get #xp_3 leMinions.temp
execute if score @s leMinions.admin_level matches 4 store result storage le_minions:stats egg_progress.xp int 1 run scoreboard players get #xp_4 leMinions.temp
execute if score @s leMinions.admin_level matches 5 store result storage le_minions:stats egg_progress.xp int 1 run scoreboard players get #xp_5 leMinions.temp
$function le_minions:minions/item/create {spawn_egg:"$(spawn_egg)",type:"$(type)",material:"$(material)",time_action:"$(time_action)"}

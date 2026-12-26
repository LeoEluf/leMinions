# Reads storage panel row (one registry entry). #st: 1 working, 2 paused, 3 full, 4 blocked. #why (paused): 1 turned
# off, 2 paused from panel, 3 Peaceful. #xp 1: export problem. World pauses are applied here, so entries of unloaded
# minions already show them.
execute store result score #st leMinions.temp run data get storage le_minions:panel row.st
scoreboard players set #why leMinions.temp 0
scoreboard players set #xp leMinions.temp 0
execute store result score #fam leMinions.temp run data get storage le_minions:panel row.fam
execute if score .pause_all leMinions.config matches 1 run scoreboard players set #why leMinions.temp 2
execute if score .pause_f1 leMinions.config matches 1 if score #fam leMinions.temp matches 1 run scoreboard players set #why leMinions.temp 2
execute if score .pause_f2 leMinions.config matches 1 if score #fam leMinions.temp matches 2 run scoreboard players set #why leMinions.temp 2
execute if score .pause_f3 leMinions.config matches 1 if score #fam leMinions.temp matches 3 run scoreboard players set #why leMinions.temp 2
execute if score .pause_f4 leMinions.config matches 1 if score #fam leMinions.temp matches 4 run scoreboard players set #why leMinions.temp 2
execute if score .pause_f5 leMinions.config matches 1 if score #fam leMinions.temp matches 5 run scoreboard players set #why leMinions.temp 2
execute if score .pause_f6 leMinions.config matches 1 if score #fam leMinions.temp matches 6 run scoreboard players set #why leMinions.temp 2
execute if score .pause_hostile leMinions.config matches 1 if data storage le_minions:panel row{hostile:1b} run scoreboard players set #why leMinions.temp 2
execute if data storage le_minions:panel row{off:1b} run scoreboard players set #why leMinions.temp 1
execute if data storage le_minions:panel row{peace:1b,off:1b} run scoreboard players set #why leMinions.temp 3
execute if score #why leMinions.temp matches 1.. run scoreboard players set #st leMinions.temp 2
execute unless score .export_pause leMinions.config matches 1 if data storage le_minions:panel row{export:1b} unless data storage le_minions:panel row{xs:0} run scoreboard players set #xp leMinions.temp 1

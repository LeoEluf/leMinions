# Executor: minion marker at its position, when its panel_rev differs from .panel_rev: first load, or a world
# option or pause changed while loaded or since it was unloaded.
scoreboard players operation @s leMinions.panel_rev = .panel_rev leMinions.config
scoreboard players set #bulk leMinions.temp 0
execute if score .pause_all leMinions.config matches 1 run scoreboard players set #bulk leMinions.temp 1
execute if score .pause_f1 leMinions.config matches 1 if data entity @s data.leMinions{type:"1"} run scoreboard players set #bulk leMinions.temp 1
execute if score .pause_f2 leMinions.config matches 1 if data entity @s data.leMinions{type:"2"} run scoreboard players set #bulk leMinions.temp 1
execute if score .pause_f3 leMinions.config matches 1 if data entity @s data.leMinions{type:"3"} run scoreboard players set #bulk leMinions.temp 1
execute if score .pause_f4 leMinions.config matches 1 if data entity @s data.leMinions{type:"4"} run scoreboard players set #bulk leMinions.temp 1
execute if score .pause_f5 leMinions.config matches 1 if data entity @s data.leMinions{type:"5"} run scoreboard players set #bulk leMinions.temp 1
execute if score .pause_f6 leMinions.config matches 1 if data entity @s data.leMinions{type:"6"} run scoreboard players set #bulk leMinions.temp 1
execute if score .pause_hostile leMinions.config matches 1 if entity @s[tag=leMinions.hostile] run scoreboard players set #bulk leMinions.temp 1
execute if score #bulk leMinions.temp matches 1 if entity @s[tag=!leMinions.bulk_off] run function le_minions:panel/sync_pause
execute if score #bulk leMinions.temp matches 0 if entity @s[tag=leMinions.bulk_off] run function le_minions:panel/sync_resume
# Visual mobs are rebuilt with the current detail option (mobs[] is kept).
execute if entity @s[tag=leMinions.hunt_body] run function le_minions:minions/work/hunt/despawn
# Text above the minion from its current state (cleared when text displays are off).
tag @s add leMinions.holo_text
execute if entity @s[tag=!leMinions.holo] run function le_minions:minions/holo/restore_display
execute if score .animation leMinions.config matches -1 run function le_minions:minions/animation/reset
execute if score .animation leMinions.config matches -1 if entity @s[tag=leMinions.power_off] run function le_minions:minions/animation/idle
tag @s add leMinions.ui_dirty
function le_minions:panel/reg/upsert

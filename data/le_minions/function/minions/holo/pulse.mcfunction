# Executor: minion marker at its own position. Draws one pulse for the players that last asked for this minion.
function le_minions:minions/holo/countdown
function le_minions:minions/holo/sound/pulse
scoreboard players operation #holo_id leMinions.temp = @s leMinions.id
execute as @a if score @s leMinions.holo_view = #holo_id leMinions.temp run tag @s add leMinions.holo_viewer
execute unless entity @a[tag=leMinions.holo_viewer] run return 0

scoreboard players set #holo_red leMinions.temp 0
scoreboard players set #holo_yellow leMinions.temp 0
scoreboard players set #holo_unloaded leMinions.temp 0
execute if data entity @s data.leMinions{type:"4"} run function le_minions:minions/holo/tree/start
execute if data entity @s data.leMinions{type:"5"} run function le_minions:minions/holo/hunt/start
execute if data entity @s data.leMinions{type:"6"} run function le_minions:minions/holo/fish/start
execute unless data entity @s data.leMinions{type:"4"} unless data entity @s data.leMinions{type:"5"} unless data entity @s data.leMinions{type:"6"} run function le_minions:minions/holo/grid/start
function le_minions:minions/holo/legend
function le_minions:minions/holo/sound/result
tag @a[tag=leMinions.holo_viewer] remove leMinions.holo_viewer

# Executor: minion marker. Resumes from the frozen timer: no action is replayed for the time spent off.
execute if entity @s[tag=leMinions.hostile] if score #difficulty leMinions.temp matches 0 run return run title @a[tag=this_player] actionbar {text:"Paused: Peaceful difficulty",color:"red"}
execute if entity @s[tag=leMinions.hostile] run scoreboard players operation @s leMinions.peace_seen = #peace_epoch leMinions.temp
data remove entity @s data.leMinions.peace_paused
tag @s remove leMinions.warned
data remove entity @s data.leMinions.power_off
tag @s add leMinions.reg_dirty
execute if entity @s[tag=leMinions.bulk_off] run tag @s add leMinions.ui_dirty
execute if entity @s[tag=leMinions.bulk_off] run return run title @a[tag=this_player] actionbar {text:"Still paused from the panel",color:"gold"}
tag @s remove leMinions.power_off
function le_minions:minions/animation/reset
execute if data entity @s data.leMinions.display.storage_full run function le_minions:minions/animation/idle
function le_minions:minions/ui/action/power/on_display
execute as @p[tag=this_player] at @s run function le_minions:sound/toggle_on
tag @s add leMinions.ui_dirty
return 1

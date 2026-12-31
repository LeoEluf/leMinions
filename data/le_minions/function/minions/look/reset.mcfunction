# Executor: minion marker; this_player is the validated clicker. Slot 21 Shift-click: back to the catalog look.
# The hat and the tool are returned; the dye and the name tag were used up.
execute unless data entity @s data.leMinions.look run return run execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/deny
scoreboard players set #look_ok leMinions.temp 0
scoreboard players set #look_ok2 leMinions.temp 0
execute store result score #look_ok leMinions.temp run function le_minions:minions/look/return {part:"hat"}
execute store result score #look_ok2 leMinions.temp run function le_minions:minions/look/return {part:"tool"}
execute if score #look_ok leMinions.temp matches 1 if score #look_ok2 leMinions.temp matches 1 run data remove entity @s data.leMinions.look
execute at @s run function le_minions:minions/look/apply
function le_minions:minions/display/state
tag @s add leMinions.ui_dirty
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/upgrade_remove
return 1

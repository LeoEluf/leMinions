# The button positions this action at the marker. Further ticks can finish a failed delivery.
execute positioned ~ ~-1 ~ unless function le_minions:minions/ui/input/return_unclaimed run return fail
execute as @p[tag=this_player] at @s run function le_minions:sound/pickup
particle minecraft:cloud ~ ~.5 ~ 0 0 0 0.05 5 normal
# Remember who asked: the removal can finish on a later tick.
scoreboard players reset @s leMinions.actor
execute as @a[tag=this_player,limit=1] run function le_minions:progress/player_id
scoreboard players operation @s leMinions.actor = @a[tag=this_player,limit=1] leMinions.player_id
execute if entity @s[tag=leMinions.moving] run function le_minions:minions/move/clear
tag @s add leMinions.removing
tag @s remove leMinions.working
return run function le_minions:minions/ui/action/remove/finish

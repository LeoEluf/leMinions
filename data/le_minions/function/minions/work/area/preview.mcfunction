# The area grew: show the plan and wait 160 ticks before working, so the player can move blocks out of the new edge.
scoreboard players set @s leMinions.area_hold 160
execute at @s run function le_minions:minions/ui/action/holo_plan

# Executor: minion marker. Tags leMinions.hunt_mine on the entities that carry its id.
tag @e[tag=leMinions.hunt_mine] remove leMinions.hunt_mine
tag @e[tag=leMinions.hunt_target] remove leMinions.hunt_target
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
execute as @e[tag=leMinions.hunt_part,distance=..7] if score @s leMinions.id = #minion_id leMinions.temp run tag @s add leMinions.hunt_mine

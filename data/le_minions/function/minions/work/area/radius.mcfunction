# Executor: minion marker. Sets #area_r: the installed radius, or the base one, inside 1..max_radius.
execute store result score #area_r leMinions.temp run data get storage le_minions:stats areas.base_radius
execute if data entity @s data.leMinions.area.radius store result score #area_r leMinions.temp run data get entity @s data.leMinions.area.radius
execute store result score #area_max leMinions.temp run data get storage le_minions:stats areas.max_radius
scoreboard players operation #area_r leMinions.temp < #area_max leMinions.temp
execute unless score #area_r leMinions.temp matches 1.. run scoreboard players set #area_r leMinions.temp 1

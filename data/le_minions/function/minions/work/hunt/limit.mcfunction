# Executor: minion marker. #area_r, #area_min and #hunt_max (mobs alive at once).
function le_minions:minions/work/area/radius
scoreboard players operation #area_min leMinions.temp = #area_r leMinions.temp
scoreboard players operation #area_min leMinions.temp *= #-1 leMinions.temp
execute store result score #hunt_max leMinions.temp run data get storage le_minions:stats areas.mob_limit
execute if data entity @s data.leMinions.area.mob_limit store result score #hunt_max leMinions.temp run data get entity @s data.leMinions.area.mob_limit
# Upgrade: More Mobs.
execute store result score #hunt_extra leMinions.temp run data get storage le_minions:stats areas.mob_extra
execute if function le_minions:minions/upgrades/effects/more_mobs/active run scoreboard players operation #hunt_max leMinions.temp += #hunt_extra leMinions.temp
# Diamond milestone.
execute if data entity @s data.leMinions.bonus.mobs run scoreboard players add #hunt_max leMinions.temp 1

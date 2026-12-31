# Base time x level multiplier, then the fuel reduction.
execute store result score @s leMinions.time_action run data get entity @s data.leMinions.stats.time_action 10
function le_minions:minions/level/table
scoreboard players operation @s leMinions.time_action *= #lv_mult leMinions.temp
scoreboard players operation @s leMinions.time_action /= #100 leMinions.temp
execute store result score #efficiency leMinions.temp run data get entity @s data.leMinions.efficiency
scoreboard players operation #calc leMinions.time_action = @s leMinions.time_action
scoreboard players operation #calc leMinions.time_action *= #efficiency leMinions.temp
scoreboard players operation #calc leMinions.time_action /= #100 leMinions.temp
scoreboard players operation @s leMinions.time_action -= #calc leMinions.time_action
# Order: catalog base, level multiplier, fuel reduction, area upgrade, More Mobs, bonuses. Always from the base, so no bonus stacks.
execute if data entity @s data.leMinions.area.time_pct run function le_minions:minions/work/area/time
# Upgrade: More Mobs hunts faster.
execute if function le_minions:minions/upgrades/effects/more_mobs/active run function le_minions:minions/upgrades/effects/more_mobs/time
# Earned bonuses, last.
execute if data entity @s data.leMinions.bonus.speed run function le_minions:minions/perks/time
execute store result entity @s data.leMinions.time_action float 0.1 run scoreboard players get @s leMinions.time_action
scoreboard players operation @s leMinions.time_action /= #10 leMinions.temp
# The running wait never exceeds the new interval; a two-block round keeps its longer limit.
scoreboard players operation #wait_max leMinions.temp = @s leMinions.time_action
execute if score @s leMinions.round_pct matches 101.. run scoreboard players operation #wait_max leMinions.temp *= @s leMinions.round_pct
execute if score @s leMinions.round_pct matches 101.. run scoreboard players operation #wait_max leMinions.temp /= #100 leMinions.temp
execute if score @s leMinions.timer > #wait_max leMinions.temp run scoreboard players operation @s leMinions.timer = #wait_max leMinions.temp

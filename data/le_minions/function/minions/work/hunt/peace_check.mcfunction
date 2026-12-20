# Executor: hostile mob minion marker, every tick (two score tests). The epoch also catches a Peaceful period
# that happened while the minion was unloaded.
execute unless score @s leMinions.peace_seen = #peace_epoch leMinions.temp run return run function le_minions:minions/work/hunt/peaceful
execute if score #difficulty leMinions.temp matches 0 if entity @s[tag=!leMinions.power_off] run function le_minions:minions/work/hunt/peaceful

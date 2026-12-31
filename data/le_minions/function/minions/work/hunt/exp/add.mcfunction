# Executor: owner marker, called by hunt/kill once per paid mob. Experience waits in data.leMinions.xp_bank until a player
# takes it from the menu (it is not data.leMinions.xp, the level progress of the minion).
# A killing blow by a player is worth the vanilla value, a kill by the minion half of it; the half point left is kept in
# xp_bank_rem. At #exp_max the minion keeps working and the bank stops growing.
execute unless data entity @s data.leMinions.stats.exp run return 0
data modify storage le_minions:stats exp_roll set from entity @s data.leMinions.stats.exp
execute store result score #exp_gain leMinions.temp run data get storage le_minions:stats exp_roll.min
execute store result score #exp_top leMinions.temp run data get storage le_minions:stats exp_roll.max
execute if score #exp_top leMinions.temp > #exp_gain leMinions.temp run function le_minions:minions/work/hunt/exp/roll with storage le_minions:stats exp_roll
data remove storage le_minions:stats exp_roll
# From here on in half points.
execute if entity @a[tag=leMinions.striker] run scoreboard players operation #exp_gain leMinions.temp *= #2 leMinions.temp
execute if data entity @s data.leMinions.bonus.mob_xp run function le_minions:minions/perks/mob_xp
execute store result score #exp_bank leMinions.temp run data get entity @s data.leMinions.xp_bank
execute store result score #exp_rem leMinions.temp run data get entity @s data.leMinions.xp_bank_rem
scoreboard players operation #exp_bank leMinions.temp *= #2 leMinions.temp
scoreboard players operation #exp_bank leMinions.temp += #exp_rem leMinions.temp
scoreboard players operation #exp_bank leMinions.temp += #exp_gain leMinions.temp
scoreboard players operation #exp_rem leMinions.temp = #exp_bank leMinions.temp
scoreboard players operation #exp_rem leMinions.temp %= #2 leMinions.temp
scoreboard players operation #exp_bank leMinions.temp /= #2 leMinions.temp
execute if score #exp_bank leMinions.temp >= #exp_max leMinions.temp run scoreboard players set #exp_rem leMinions.temp 0
scoreboard players operation #exp_bank leMinions.temp < #exp_max leMinions.temp
execute store result entity @s data.leMinions.xp_bank int 1 run scoreboard players get #exp_bank leMinions.temp
execute store result entity @s data.leMinions.xp_bank_rem int 1 run scoreboard players get #exp_rem leMinions.temp

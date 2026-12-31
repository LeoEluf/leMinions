# Executor: minion marker, called by storage/reward only after the product was credited.
# XP follows the base action time of the minion: 1 XP per #xp_ticks ticks, the remainder is kept.
execute unless data entity @s data.leMinions.level run return 0
execute store result score #xp_rem leMinions.temp run data get entity @s data.leMinions.xp_rem
execute store result score #xp_base leMinions.temp run data get entity @s data.leMinions.stats.time_action
execute if data entity @s data.leMinions.bonus.xp run function le_minions:minions/perks/xp
scoreboard players operation #xp_rem leMinions.temp += #xp_base leMinions.temp
scoreboard players operation #xp_gain leMinions.temp = #xp_rem leMinions.temp
scoreboard players operation #xp_gain leMinions.temp /= #xp_ticks leMinions.temp
scoreboard players operation #xp_rem leMinions.temp %= #xp_ticks leMinions.temp
execute store result entity @s data.leMinions.xp_rem int 1 run scoreboard players get #xp_rem leMinions.temp
execute unless score #xp_gain leMinions.temp matches 1.. run return 0
execute store result score #xp leMinions.temp run data get entity @s data.leMinions.xp
scoreboard players operation #xp leMinions.temp += #xp_gain leMinions.temp
execute store result entity @s data.leMinions.xp int 1 run scoreboard players get #xp leMinions.temp
function le_minions:minions/level/reached
execute if score #lv_new leMinions.temp > #lv leMinions.temp run function le_minions:minions/level/up

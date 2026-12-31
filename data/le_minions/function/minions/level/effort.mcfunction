# Executor: minion marker, after a preparation action succeeded (place, till, plant, grow, tree stage).
# Gives no XP by itself: the base time waits in xp_rem (ticks) until level/xp runs for a product.
execute unless data entity @s data.leMinions.level run return 0
execute store result score #xp_rem leMinions.temp run data get entity @s data.leMinions.xp_rem
execute store result score #xp_base leMinions.temp run data get entity @s data.leMinions.stats.time_action
execute if data entity @s data.leMinions.bonus.xp run function le_minions:minions/perks/xp
scoreboard players operation #xp_rem leMinions.temp += #xp_base leMinions.temp
scoreboard players operation #xp_base leMinions.temp *= #xp_pending_actions leMinions.temp
scoreboard players operation #xp_rem leMinions.temp < #xp_base leMinions.temp
execute store result entity @s data.leMinions.xp_rem int 1 run scoreboard players get #xp_rem leMinions.temp

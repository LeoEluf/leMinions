# Reward of technical/egg_used, run by the player right after using a spawn egg on a block.
# The new setup marker (processed on a later tick) remembers who used it. Vanilla eggs create no marker, so nothing happens.
advancement revoke @s only le_minions:technical/egg_used
function le_minions:progress/player_id
tag @s add leMinions.actor_now
execute as @e[type=marker,tag=leMinions.minion_setup,tag=!leMinions.minion,distance=..8] unless score @s leMinions.actor matches 1.. run scoreboard players operation @s leMinions.actor = @a[tag=leMinions.actor_now,limit=1] leMinions.player_id
tag @s remove leMinions.actor_now

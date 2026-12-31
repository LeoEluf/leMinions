execute if data entity @s data.leMinions.offer.opts[2] run return 1
execute unless data storage le_minions:stats perk_pool[0] run return 0
data modify storage le_minions:stats perk_pick set value {i:0,max:0}
execute store result score #pk_n leMinions.temp run data get storage le_minions:stats perk_pool
scoreboard players remove #pk_n leMinions.temp 1
execute store result storage le_minions:stats perk_pick.max int 1 run scoreboard players get #pk_n leMinions.temp
# /random needs at least two values.
execute if score #pk_n leMinions.temp matches 1.. run function le_minions:minions/perks/offer/roll with storage le_minions:stats perk_pick
function le_minions:minions/perks/offer/take with storage le_minions:stats perk_pick
function le_minions:minions/perks/offer/draw

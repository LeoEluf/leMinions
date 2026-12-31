# Executor: minion marker with an offer. Completes it up to 3 different options that suit this minion.
data modify storage le_minions:stats perk_pool set from storage le_minions:stats perks.pools.low
execute if data entity @s data.leMinions.offer{lv:5} run data modify storage le_minions:stats perk_pool set from storage le_minions:stats perks.pools.high
execute if data entity @s data.leMinions{type:"5"} run data remove storage le_minions:stats perk_pool[{id:"bonus_yield"}]
execute if data entity @s data.leMinions{type:"5"} run data remove storage le_minions:stats perk_pool[{id:"bonus_yield_5"}]
execute unless data entity @s data.leMinions{type:"5"} run data remove storage le_minions:stats perk_pool[{id:"trophy_hunter"}]
execute unless data entity @s data.leMinions{type:"5"} run data remove storage le_minions:stats perk_pool[{id:"trophy_hunter_5"}]
execute if data entity @s data.leMinions{level:5} run data remove storage le_minions:stats perk_pool[{id:"fast_learner"}]
execute if data entity @s data.leMinions.offer.opts[0] run function le_minions:minions/perks/offer/drop with entity @s data.leMinions.offer.opts[0]
execute if data entity @s data.leMinions.offer.opts[1] run function le_minions:minions/perks/offer/drop with entity @s data.leMinions.offer.opts[1]
function le_minions:minions/perks/offer/draw
data remove storage le_minions:stats perk_pool
data remove storage le_minions:stats perk_pick

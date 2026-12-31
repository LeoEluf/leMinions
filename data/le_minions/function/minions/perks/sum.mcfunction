# Executor: minion marker. data.leMinions.bonus = sum of the catalog values of perks[], inside the limits. Only values above 0 are written:
# a minion without bonuses has no such field. Always rebuilt from perks[], so nothing accumulates. An unknown id counts as 0 and is kept.
# Whoever calls this must run level/apply next (bonus.time is written by update_time_action).
data remove entity @s data.leMinions.bonus
execute unless data entity @s data.leMinions.perks[0] run return 0
scoreboard players set #pk_storage leMinions.temp 0
scoreboard players set #pk_speed leMinions.temp 0
scoreboard players set #pk_yield leMinions.temp 0
scoreboard players set #pk_event leMinions.temp 0
scoreboard players set #pk_xp leMinions.temp 0
scoreboard players set #pk_mob_xp leMinions.temp 0
scoreboard players set #pk_rare leMinions.temp 0
scoreboard players set #pk_stacks leMinions.temp 0
scoreboard players set #pk_mobs leMinions.temp 0
data modify storage le_minions:stats perk_queue set from entity @s data.leMinions.perks
function le_minions:minions/perks/sum_next
data remove storage le_minions:stats perk_queue
data remove storage le_minions:stats perk_v
function le_minions:minions/perks/write {k:"storage"}
function le_minions:minions/perks/write {k:"speed"}
function le_minions:minions/perks/write {k:"yield"}
function le_minions:minions/perks/write {k:"event"}
function le_minions:minions/perks/write {k:"xp"}
function le_minions:minions/perks/write {k:"mob_xp"}
function le_minions:minions/perks/write {k:"rare"}
function le_minions:minions/perks/write {k:"stacks"}
function le_minions:minions/perks/write {k:"mobs"}

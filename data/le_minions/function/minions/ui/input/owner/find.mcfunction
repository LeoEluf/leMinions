# Executor: minion marker, positioned at the barrel. Input: storage le_minions:ui in (the deposited stacks).
# Tags leMinions.ui_claim on whoever deposited them and leMinions.reacher on every player in reach; the caller clears both.
# Every menu slot holds an icon, so a deposit always swaps that icon to the depositor's cursor, hotbar or offhand.
# The icon carries minion, revision and slot, which identifies the player whatever the number of players nearby.
function le_minions:player/reach/tag_reachers
tag @a[tag=leMinions.ui_claim] remove leMinions.ui_claim
data modify storage le_minions:ui owner set value {}
execute store result storage le_minions:ui owner.minion_id int 1 run scoreboard players get @s leMinions.id
execute store result storage le_minions:ui owner.revision int 1 run scoreboard players get @s leMinions.ui_revision
data modify storage le_minions:ui owner_queue set from storage le_minions:ui in
function le_minions:minions/ui/input/owner/next
data remove storage le_minions:ui owner_queue
# Several clicks in one tick can leave the player with the icon of another slot of this same menu.
execute unless entity @a[tag=leMinions.ui_claim] run function le_minions:minions/ui/input/owner/any with storage le_minions:ui owner
# No icon left as evidence: a player alone in reach is still the only candidate.
execute store result score #ui_players leMinions.temp if entity @a[tag=leMinions.reacher]
execute unless entity @a[tag=leMinions.ui_claim] if score #ui_players leMinions.temp matches 1 run tag @a[tag=leMinions.reacher] add leMinions.ui_claim
execute store result score #ui_claimants leMinions.temp if entity @a[tag=leMinions.ui_claim]

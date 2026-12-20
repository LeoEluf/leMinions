# Executor: minion marker, positioned at the barrel. Arguments: slot, other (upgrade keys), pos (barrel slot).
data modify storage le_minions:stats varied set value {}
$data modify storage le_minions:stats varied.slot set value $(slot)
$data modify storage le_minions:stats varied.other set value $(other)
$data modify storage le_minions:stats varied.pos set value $(pos)
$data modify storage le_minions:stats varied.stack set from block ~ ~ ~ Items[{Slot:$(pos)b}]
data modify storage le_minions:stats varied.uid set from storage le_minions:stats varied.stack.components."minecraft:custom_data".le_minions_upgrade.id

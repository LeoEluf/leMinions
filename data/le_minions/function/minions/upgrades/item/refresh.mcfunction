# Executor: minion marker. Argument: slot (19 or 20). Gives an installed upgrade the current catalog name and lore.
# Only these two components of the stored stack change; anything else on the item is kept.
$execute unless data entity @s data.leMinions.ui.upgrades.$(slot).stack run return 0
$data modify storage le_minions:stats varied.uid set from entity @s data.leMinions.ui.upgrades.$(slot).id
execute unless function le_minions:minions/upgrades/item/lookup run return 0
$data modify entity @s data.leMinions.ui.upgrades.$(slot).stack.components."minecraft:item_name" set from storage le_minions:stats varied.def.item.components."minecraft:item_name"
$data modify entity @s data.leMinions.ui.upgrades.$(slot).stack.components."minecraft:lore" set from storage le_minions:stats varied.def.item.components."minecraft:lore"

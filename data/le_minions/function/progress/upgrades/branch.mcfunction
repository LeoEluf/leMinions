# Executor: minion marker. Opens the branches of the upgrade tab that this minion can use, for the players tagged leMinions.branch.
advancement grant @a[tag=leMinions.branch] only le_minions:upgrades/guide/workshop
execute if data entity @s data.leMinions{type:"1"} run advancement grant @a[tag=leMinions.branch] only le_minions:upgrades/guide/mining
execute if data entity @s data.leMinions{type:"3"} run advancement grant @a[tag=leMinions.branch] only le_minions:upgrades/guide/growing
execute if data entity @s data.leMinions{type:"4"} run advancement grant @a[tag=leMinions.branch] only le_minions:upgrades/guide/growing
execute if data entity @s data.leMinions{type:"5"} run advancement grant @a[tag=leMinions.branch] only le_minions:upgrades/guide/hunting
# The fishing minion has no branch of its own; Kitchen is the only upgrade it uses outside the workshop.
execute if data entity @s data.leMinions{type:"6"} run recipe give @a[tag=leMinions.branch] le_minions:upgrades/cooking
tag @a[tag=leMinions.branch] remove leMinions.branch

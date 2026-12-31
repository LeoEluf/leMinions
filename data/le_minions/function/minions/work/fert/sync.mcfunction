# Executor: minion marker. Tags read by the tick: leMinions.farmer = its crop accepts charges; leMinions.fertilizer = upgrade installed.
tag @s remove leMinions.farmer
execute if data entity @s data.leMinions{type:"3",material:"wheat"} run tag @s add leMinions.farmer
execute if data entity @s data.leMinions{type:"3",material:"carrot"} run tag @s add leMinions.farmer
execute if data entity @s data.leMinions{type:"3",material:"potato"} run tag @s add leMinions.farmer
execute if data entity @s data.leMinions{type:"3",material:"beetroot"} run tag @s add leMinions.farmer
execute if data entity @s data.leMinions{type:"3",material:"sweet_berries"} run tag @s add leMinions.farmer
tag @s remove leMinions.fertilizer
execute if function le_minions:minions/upgrades/effects/fertilizer/active run tag @s add leMinions.fertilizer

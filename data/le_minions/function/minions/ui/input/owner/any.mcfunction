# Arguments: minion_id, revision. Players holding any icon of the current menu.
$execute as @a[tag=leMinions.reacher,tag=!leMinions.ui_claim] if items entity @s player.cursor *[minecraft:custom_data~{leMinions:{minion_id:$(minion_id),revision:$(revision)}}] run tag @s add leMinions.ui_claim
$execute as @a[tag=leMinions.reacher,tag=!leMinions.ui_claim] if items entity @s hotbar.* *[minecraft:custom_data~{leMinions:{minion_id:$(minion_id),revision:$(revision)}}] run tag @s add leMinions.ui_claim
$execute as @a[tag=leMinions.reacher,tag=!leMinions.ui_claim] if items entity @s weapon.offhand *[minecraft:custom_data~{leMinions:{minion_id:$(minion_id),revision:$(revision)}}] run tag @s add leMinions.ui_claim
$execute as @a[tag=leMinions.reacher,tag=!leMinions.ui_claim] if items entity @s inventory.* *[minecraft:custom_data~{leMinions:{minion_id:$(minion_id),revision:$(revision)}}] run tag @s add leMinions.ui_claim

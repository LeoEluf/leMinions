# Executor: a player in reach. Claims the click when the cursor holds exactly what left the slot.
scoreboard players set #click_held leMinions.temp 0
$execute store result score #click_held leMinions.temp if items entity @s player.cursor *[minecraft:custom_data~{leMinions:{minion_id:$(minion_id),revision:$(revision),menu_page:"$(menu_page)",menu_slot:$(menu_slot)}}]
execute if score #click_held leMinions.temp = #click_hand leMinions.temp run tag @s add leMinions.ui_claim

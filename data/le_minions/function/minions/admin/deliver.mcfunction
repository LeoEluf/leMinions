# Executor: the admin player at their position. Input: transfer_item (complete stack).
# First empty inventory slot, otherwise dropped at the feet.
tag @s add this_player
scoreboard players set #admin_given leMinions.temp 0
execute if function le_minions:minions/ui/give_stack run scoreboard players set #admin_given leMinions.temp 1
execute if score #admin_given leMinions.temp matches 0 run function le_minions:minions/item/drop
tag @s remove this_player

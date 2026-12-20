# Removes from the candidates the products pinned in the other two slots.
data modify storage le_minions:stats pantry.taken set value []
$scoreboard players set #slot leMinions.temp $(slot)
execute unless score #slot leMinions.temp matches 7 if data entity @s data.leMinions.pantry.s7 run data modify storage le_minions:stats pantry.taken append from entity @s data.leMinions.pantry.s7
execute unless score #slot leMinions.temp matches 16 if data entity @s data.leMinions.pantry.s16 run data modify storage le_minions:stats pantry.taken append from entity @s data.leMinions.pantry.s16
execute unless score #slot leMinions.temp matches 25 if data entity @s data.leMinions.pantry.s25 run data modify storage le_minions:stats pantry.taken append from entity @s data.leMinions.pantry.s25
function le_minions:minions/ui/pantry/exclude_next

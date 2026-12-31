# Executor: player. Returns 1 only when the book really entered the inventory.
# Counts the books before and after: in creative with a full inventory, loot give reports success and discards the item.
execute store result score #book_had leMinions.temp run clear @s minecraft:written_book[minecraft:custom_data~{le_minions_handbook:{}}] 0
loot give @s loot le_minions:handbook
execute store result score #book_got leMinions.temp run clear @s minecraft:written_book[minecraft:custom_data~{le_minions_handbook:{}}] 0
execute unless score #book_got leMinions.temp > #book_had leMinions.temp run return fail
# The loot table gives a book without pages or edition: they live only in item_modifier/handbook.
function le_minions:handbook/update
return 1

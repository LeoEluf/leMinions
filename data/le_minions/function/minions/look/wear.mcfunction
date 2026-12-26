# Executor: the armor stand. Arguments: tool, profile, color (minion stats, with the color of the dye).
$data modify entity @s equipment merge value {chest:{count:1,id:"minecraft:leather_chestplate",components:{"minecraft:dyed_color":$(color)}},legs:{count:1,id:"minecraft:leather_leggings",components:{"minecraft:dyed_color":$(color)}},feet:{count:1,id:"minecraft:leather_boots",components:{"minecraft:dyed_color":$(color)}}}
$data modify entity @s equipment.mainhand set value {count:1,id:"$(tool)"}
$data modify entity @s equipment.head set value {count:1,id:"minecraft:player_head",components:{"minecraft:profile":$(profile)}}

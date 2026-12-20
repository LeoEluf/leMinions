execute in overworld run data remove block 99999 -64 99999 Items

$execute in overworld run data modify block 99999 -64 99999 Items set value [{id:"$(spawn_egg)",count:1,Slot:0b,components:{"minecraft:entity_data": {id:"minecraft:marker",Tags:["leMinions.minion_setup","new"],data:{spawn_egg: "$(spawn_egg)", type:"$(type)", material: "$(material)", time_action: "$(time_action)"}}, "minecraft:item_name": '"§aMinion§r"',"minecraft:lore": []}}]

$function le_minions:minions/item/item_name with storage le_minions:stats $(type).$(material)
$execute in overworld run data modify block 99999 -64 99999 Items[{Slot:0b}].components."minecraft:lore" set from storage le_minions:stats item_lore.$(type).$(material)
function le_minions:minions/level/egg/apply

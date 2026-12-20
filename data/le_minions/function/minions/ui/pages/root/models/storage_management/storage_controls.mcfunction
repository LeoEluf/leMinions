# The collection summary at slot 8 is rendered separately.
execute unless data entity @s data.leMinions{export_stock:1b} run function le_minions:minions/ui/pages/root/models/storage_management/export_button {label:"§c○ Chest Export: OFF",action:"§e▶ §7Click: turn on",glint:false,id:"minecraft:copper_chest"}
execute if data entity @s data.leMinions{export_stock:1b} run function le_minions:minions/ui/pages/root/models/storage_management/export_button {label:"§a● Chest Export: ON",action:"§e▶ §7Click: turn off",glint:true,id:"minecraft:oxidized_copper_chest"}

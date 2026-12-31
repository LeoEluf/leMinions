# A real stack replacing an installed icon is validated before the old upgrade is returned.
function le_minions:minions/level/slot/level
execute if data entity @s data.leMinions.ui.upgrades.1 if data block ~ ~ ~ Items[{Slot:0b}] unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/storage/replace {slot:"1",pos:"0"}
execute if data entity @s data.leMinions.ui.upgrades.2 if data block ~ ~ ~ Items[{Slot:1b}] unless data block ~ ~ ~ Items[{Slot:1b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/storage/replace {slot:"2",pos:"1"}
execute if data entity @s data.leMinions.ui.upgrades.10 if data block ~ ~ ~ Items[{Slot:9b}] unless data block ~ ~ ~ Items[{Slot:9b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/fuel/replace {slot:"10",pos:"9"}
execute if data entity @s data.leMinions.ui.upgrades.11 if data block ~ ~ ~ Items[{Slot:10b}] unless data block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/fuel/replace {slot:"11",pos:"10"}

# Inputs are real stacks in a vanished placeholder slot.
execute unless data entity @s data.leMinions.ui.upgrades.1 if data block ~ ~ ~ Items[{Slot:0b}] unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/storage/start {slot:"1",pos:"0"}
execute if score #slot_level leMinions.temp matches 2.. unless data entity @s data.leMinions.ui.upgrades.2 if data block ~ ~ ~ Items[{Slot:1b}] unless data block ~ ~ ~ Items[{Slot:1b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/storage/start {slot:"2",pos:"1"}
execute if score #slot_level leMinions.temp matches ..1 unless data entity @s data.leMinions.ui.upgrades.2 if data block ~ ~ ~ Items[{Slot:1b}] unless data block ~ ~ ~ Items[{Slot:1b}].components."minecraft:custom_data".leMinions run function le_minions:minions/level/slot/refuse {level:"2"}
execute unless data entity @s data.leMinions.ui.upgrades.10 if data block ~ ~ ~ Items[{Slot:9b}] unless data block ~ ~ ~ Items[{Slot:9b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/fuel/start {slot:"10",pos:"9"}
execute if score #slot_level leMinions.temp matches 3.. unless data entity @s data.leMinions.ui.upgrades.11 if data block ~ ~ ~ Items[{Slot:10b}] unless data block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/fuel/start {slot:"11",pos:"10"}
execute if score #slot_level leMinions.temp matches ..2 unless data entity @s data.leMinions.ui.upgrades.11 if data block ~ ~ ~ Items[{Slot:10b}] unless data block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".leMinions run function le_minions:minions/level/slot/refuse {level:"3"}

# Varied upgrades
execute if data entity @s data.leMinions.ui.upgrades.19 if data block ~ ~ ~ Items[{Slot:18b}] unless data block ~ ~ ~ Items[{Slot:18b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/varied/replace {slot:"19",other:"20",pos:"18"}
execute unless data entity @s data.leMinions.ui.upgrades.19 if data block ~ ~ ~ Items[{Slot:18b}] unless data block ~ ~ ~ Items[{Slot:18b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/varied/start {slot:"19",other:"20",pos:"18"}
execute if data entity @s data.leMinions.ui.upgrades.20 if data block ~ ~ ~ Items[{Slot:19b}] unless data block ~ ~ ~ Items[{Slot:19b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/varied/replace {slot:"20",other:"19",pos:"19"}
execute if score #slot_level leMinions.temp matches 4.. unless data entity @s data.leMinions.ui.upgrades.20 if data block ~ ~ ~ Items[{Slot:19b}] unless data block ~ ~ ~ Items[{Slot:19b}].components."minecraft:custom_data".leMinions run function le_minions:minions/ui/action/upgrades/varied/start {slot:"20",other:"19",pos:"19"}
execute if score #slot_level leMinions.temp matches ..3 unless data entity @s data.leMinions.ui.upgrades.20 if data block ~ ~ ~ Items[{Slot:19b}] unless data block ~ ~ ~ Items[{Slot:19b}].components."minecraft:custom_data".leMinions run function le_minions:minions/level/slot/refuse {level:"4"}

# Appearance
execute if data block ~ ~ ~ Items[{Slot:21b}] unless data block ~ ~ ~ Items[{Slot:21b}].components."minecraft:custom_data".leMinions run function le_minions:minions/look/input

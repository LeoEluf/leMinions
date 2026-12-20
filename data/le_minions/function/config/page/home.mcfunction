# tellraw @s "\n\n\n\n\n"

function le_minions:config/header

#animation
execute if score .animation leMinions.config matches -1 run data modify storage le_minions:stats config.animation set value {enable: [{"text": "§7On", "hover_event":{"action":"show_text", "value":"§eClick to enable"}, "click_event": {"action": "run_command", "command": "/trigger leMinions.config set 101"}}], disable: [{"text": "§c§l✖ Off"}]}

execute if score .animation leMinions.config matches 1 run data modify storage le_minions:stats config.animation set value {enable: [{"text": "§a§l✔ On"}], disable: [{"text": "§7Off", "hover_event":{"action":"show_text", "value":"§eClick to disable"}, "click_event": {"action": "run_command", "command": "/trigger leMinions.config set 101"}}]}

tellraw @s ["   ",{"text": "Animation", "color": "#CCCCFF", "hover_event": {"action": "show_text","value": "All minions' animations when placing and breaking blocks.\n\n§lAlso disable rotation.\n\n§7Default: §aOn\n§7Performance: §eMedium"}},"      §l ",{"nbt": "config.animation.enable", "storage": "le_minions:stats","interpret": true}, " §7| ",{"nbt": "config.animation.disable", "storage": "le_minions:stats","interpret": true}]

#rotation
execute if score .rotation leMinions.config matches -2 run data modify storage le_minions:stats config.rotation set value {enable: [{"text": "§7§mOn", "hover_event":{"action":"show_text", "value":"§cTurn Animation on first"}}], disable: [{"text": "§c§l§mOff", "hover_event":{"action":"show_text", "value":"§cTurn Animation on first"}}], bar: {"text":"§7§m | ", "hover_event":{"action":"show_text", "value":"§cTurn Animation on first"}}}

execute if score .rotation leMinions.config matches -1 run data modify storage le_minions:stats config.rotation set value {enable: [{"text": "§7On", "hover_event":{"action":"show_text", "value":"§eClick to enable"}, "click_event": {"action": "run_command", "command": "/trigger leMinions.config set 102"}}], disable: [{"text": "§c§l✖ Off"}], bar: {"text":"§7 | "}}

execute if score .rotation leMinions.config matches 1 run data modify storage le_minions:stats config.rotation set value {enable: [{"text": "§a§l✔ On"}], disable: [{"text": "§7Off", "hover_event":{"action":"show_text", "value":"§eClick to disable"}, "click_event": {"action": "run_command", "command": "/trigger leMinions.config set 102"}}], bar: {"text":"§7 | "}}

tellraw @s ["   ",{"text": "Rotation", "color": "#CCCCFF", "hover_event": {"action": "show_text","value": "All minions' rotation when placing and breaking blocks.\n\n§lNeeds Animation on.\n\n§7Default: §aOn\n§7Performance: §eMedium"}},"       §l ",{"nbt": "config.rotation.enable", "storage": "le_minions:stats","interpret": true}, {"nbt": "config.rotation.bar", "storage": "le_minions:stats","interpret": true},{"nbt": "config.rotation.disable", "storage": "le_minions:stats","interpret": true}]

#sounds
execute if score .sound leMinions.config matches -1 run data modify storage le_minions:stats config.sound set value {enable: [{"text": "§7On", "hover_event":{"action":"show_text", "value":"§eClick to enable"}, "click_event": {"action": "run_command", "command": "/trigger leMinions.config set 100"}}], disable: [{"text": "§c§l✖ Off"}]}

execute if score .sound leMinions.config matches 1 run data modify storage le_minions:stats config.sound set value {enable: [{"text": "§a§l✔ On"}], disable: [{"text": "§7Off", "hover_event":{"action":"show_text", "value":"§eClick to disable"}, "click_event": {"action": "run_command", "command": "/trigger leMinions.config set 100"}}]}

tellraw @s ["   ",{"text": "Sounds", "color": "#CCCCFF", "hover_event": {"action": "show_text","value": "Sounds of working minions: placing, breaking, harvesting and alerts. Menu and scan sounds are always on.\n\n§7Default: §aOn\n§7Performance: §aLow"}},"        §l ",{"nbt": "config.sound.enable", "storage": "le_minions:stats","interpret": true}, " §7| ",{"nbt": "config.sound.disable", "storage": "le_minions:stats","interpret": true}]

#text display
execute if score .text_display leMinions.config matches -1 run data modify storage le_minions:stats config.text_display set value {enable: [{"text": "§7On", "hover_event":{"action":"show_text", "value":"§eClick to enable"}, "click_event": {"action": "run_command", "command": "/trigger leMinions.config set 103"}}], disable: [{"text": "§c§l✖ Off"}]}

execute if score .text_display leMinions.config matches 1 run data modify storage le_minions:stats config.text_display set value {enable: [{"text": "§a§l✔ On"}], disable: [{"text": "§7Off", "hover_event":{"action":"show_text", "value":"§eClick to disable"}, "click_event": {"action": "run_command", "command": "/trigger leMinions.config set 103"}}]}

tellraw @s ["   ",{"text": "Text Display", "color": "#CCCCFF", "hover_event": {"action": "show_text","value": "All text displays, including minions' conversation and status.\n\n§7Default: §aOn\n§7Performance: §eMedium"}},"   ",{"nbt": "config.text_display.enable", "storage": "le_minions:stats","interpret": true}, " §7| ",{"nbt": "config.text_display.disable", "storage": "le_minions:stats","interpret": true}]

#rare event alerts
execute if score .events leMinions.config matches -1 run data modify storage le_minions:stats config.events set value {enable: [{"text": "§7On", "hover_event":{"action":"show_text", "value":"§eClick to enable"}, "click_event": {"action": "run_command", "command": "/trigger leMinions.config set 104"}}], disable: [{"text": "§c§l✖ Off"}]}

execute if score .events leMinions.config matches 1 run data modify storage le_minions:stats config.events set value {enable: [{"text": "§a§l✔ On"}], disable: [{"text": "§7Off", "hover_event":{"action":"show_text", "value":"§eClick to disable"}, "click_event": {"action": "run_command", "command": "/trigger leMinions.config set 104"}}]}

tellraw @s ["   ",{"text": "Event Alerts", "color": "#CCCCFF", "hover_event": {"action": "show_text","value": "Message above the hotbar when a nearby minion has a rare work event.\n\n§7Default: §aOn\n§7Performance: §aLow"}},"   ",{"nbt": "config.events.enable", "storage": "le_minions:stats","interpret": true}, " §7| ",{"nbt": "config.events.disable", "storage": "le_minions:stats","interpret": true}]

#help
tellraw @s ["\n   ", {"text": "Help ☞","color": "#FF7F50", "hover_event":{"action":"show_text", "value":"§eClick to open"}, "click_event": {"action": "run_command", "command": "/trigger leMinions.config set 2"}},"\n"]

function le_minions:sound/menu_page

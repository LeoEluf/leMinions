# Interface sound, always on. Run as and at the player: items collected from the menu.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:item.bundle.remove_one master @s ~ ~ ~ 0.8 1.1
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.5 1.2

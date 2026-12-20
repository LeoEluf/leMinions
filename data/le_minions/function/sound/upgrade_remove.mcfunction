# Interface sound, always on. Run as and at the player: upgrade removed.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:item.armor.equip_chain master @s ~ ~ ~ 0.8 0.9
playsound minecraft:item.bundle.remove_one master @s ~ ~ ~ 0.7 0.8

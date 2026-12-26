# Interface sound, always on. Run as and at the player: the look of a minion changed.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:item.armor.equip_leather master @s ~ ~ ~ 0.9 1.1
playsound minecraft:item.dye.use master @s ~ ~ ~ 0.6 1.0

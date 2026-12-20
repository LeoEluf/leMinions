# Interface sound, always on. Run as and at the player: storage upgrade installed.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:block.barrel.close master @s ~ ~ ~ 0.7 1.0
playsound minecraft:block.smithing_table.use master @s ~ ~ ~ 0.5 1.4

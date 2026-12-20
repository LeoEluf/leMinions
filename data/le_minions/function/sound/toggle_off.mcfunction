# Interface sound, always on. Run as and at the player: something was turned off.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:block.lever.click master @s ~ ~ ~ 0.6 0.8
playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.6 0.7

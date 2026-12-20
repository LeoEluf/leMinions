# Interface sound, always on. Run as and at the player: something was turned on.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:block.lever.click master @s ~ ~ ~ 0.6 1.4
playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.6 1.6

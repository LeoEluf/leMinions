# Interface sound, always on. Run as and at the player: the action was refused.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:block.chest.locked master @s ~ ~ ~ 0.7 1.1
playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.6 0.6

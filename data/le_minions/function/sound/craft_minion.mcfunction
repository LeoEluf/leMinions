# Interface sound, always on: first craft of a minion type (advancement reward, run by the player).
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:block.smithing_table.use master @s ~ ~ ~ 0.8 1.0
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.3
playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 1 1.2

# Interface sound, always on. Run as and at the player: stored mob XP was collected.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.0
playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.6 1.3

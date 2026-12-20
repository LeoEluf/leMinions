# Interface sound, always on. Run as and at the player: planting side changed.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:item.spyglass.use master @s ~ ~ ~ 0.8 1.3
playsound minecraft:block.grass.place master @s ~ ~ ~ 0.8 1.2

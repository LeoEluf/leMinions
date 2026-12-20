# Interface sound, always on. Run as and at the player: fuel upgrade installed.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:item.firecharge.use master @s ~ ~ ~ 0.4 1.3
playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 0.6 1.5

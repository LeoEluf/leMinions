# Interface sound, always on. Run as and at the player: the whole stock was collected.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:item.bundle.drop_contents master @s ~ ~ ~ 0.9 1.0
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.4 1.3

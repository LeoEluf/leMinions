# Interface sound, always on. Run as and at the player: the minion was picked up.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.5 1.5
playsound minecraft:entity.armor_stand.break master @s ~ ~ ~ 0.8 1.2
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.6 0.8

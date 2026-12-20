# Interface sound, always on: items placed in the menu came back.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.6 0.8

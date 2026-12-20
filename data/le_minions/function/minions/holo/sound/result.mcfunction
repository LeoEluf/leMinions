# Accent after a scan: low note for missing soil or support, buzz for obstacles, bright chime when ready.
execute if score #holo_red leMinions.temp matches 1.. run playsound minecraft:block.note_block.bass block @a[tag=!leMinions.mute_ui,distance=..16] ~ ~ ~ 0.7 0.6
execute if score #holo_yellow leMinions.temp matches 1.. run playsound minecraft:block.note_block.bit block @a[tag=!leMinions.mute_ui,distance=..16] ~ ~ ~ 0.5 0.7
execute if score #holo_red leMinions.temp matches 0 if score #holo_yellow leMinions.temp matches 0 if score #holo_unloaded leMinions.temp matches 0 run playsound minecraft:block.note_block.chime block @a[tag=!leMinions.mute_ui,distance=..16] ~ ~ ~ 0.6 1.4

# Played at the minion for players nearby: its broken barrel was put back. Always on.
# A repair sound (hammering + magic charge), so it is not mistaken for someone opening a barrel.
playsound minecraft:block.smithing_table.use master @a[tag=!leMinions.mute_ui,distance=..16] ~ ~ ~ 0.9 1.1
playsound minecraft:block.respawn_anchor.charge master @a[tag=!leMinions.mute_ui,distance=..16] ~ ~ ~ 0.7 1.4

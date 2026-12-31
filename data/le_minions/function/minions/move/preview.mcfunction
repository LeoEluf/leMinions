# Executor: the player, at the cell for the barrel. Only this player sees the outline; the text says why a place is refused.
execute if score #mv_bad leMinions.temp matches 0 run particle minecraft:dust{color:[0.3,1.0,0.3],scale:1.0} ~ ~.5 ~ .25 .25 .25 0 14 force @s
execute if score #mv_bad leMinions.temp matches 0 run particle minecraft:dust{color:[0.6,1.0,0.6],scale:0.7} ~ ~1.4 ~ .12 .2 .12 0 8 force @s
execute if score #mv_bad leMinions.temp matches 10 run particle minecraft:dust{color:[1.0,0.85,0.0],scale:1.0} ~ ~.5 ~ .25 .4 .25 0 14 force @s
execute if score #mv_bad leMinions.temp matches 1..4 run particle minecraft:dust{color:[1.0,0.2,0.2],scale:1.0} ~ ~.5 ~ .25 .25 .25 0 14 force @s
execute if score #mv_bad leMinions.temp matches 0 run return run function le_minions:minions/move/bar {text:"§a⇄ Shift: move here"}
execute if score #mv_bad leMinions.temp matches 1 run return run function le_minions:minions/move/bar {text:"§c✖ Too far: 20 blocks at most"}
execute if score #mv_bad leMinions.temp matches 2 run return run function le_minions:minions/move/bar {text:"§c✖ No room for the barrel and the minion"}
execute if score #mv_bad leMinions.temp matches 3 run return run function le_minions:minions/move/bar {text:"§c✖ Too close to another minion"}
execute if score #mv_bad leMinions.temp matches 4 run return run function le_minions:minions/move/bar {text:"§c✖ Someone is standing there"}
function le_minions:minions/move/bar {text:"§e⇄ Shift: keep it here"}

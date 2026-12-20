# Executor: the admin player. Arguments: tool, level. Runs the tool on the nearest minion within 8 blocks.
tag @s add leMinions.admin_now
scoreboard players set #admin_found leMinions.temp 0
$execute as @e[type=marker,tag=leMinions.minion,distance=..8,sort=nearest,limit=1] at @s run function le_minions:minions/admin/tool/$(tool) {level:$(level)}
execute if score #admin_found leMinions.temp matches 0 run tellraw @s {text:"[Admin] No minion within 8 blocks.",color:"red"}
tag @s remove leMinions.admin_now

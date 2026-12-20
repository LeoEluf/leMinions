execute as @a[tag=leMinions.panel_req,scores={leMinions.config=1..}] at @s run function le_minions:config/trigger
tag @a remove leMinions.panel_req

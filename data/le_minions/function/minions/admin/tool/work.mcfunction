# Executor: minion marker. Ends the current wait; a minion that is off or full still does not work.
scoreboard players set #admin_found leMinions.temp 1
scoreboard players set @s leMinions.timer 1
scoreboard players reset @s leMinions.area_hold
tellraw @a[tag=leMinions.admin_now] {text:"[Admin] Next action now.",color:"gray"}
execute if entity @s[tag=leMinions.power_off] run tellraw @a[tag=leMinions.admin_now] {text:"[Admin] This minion is turned off.",color:"yellow"}

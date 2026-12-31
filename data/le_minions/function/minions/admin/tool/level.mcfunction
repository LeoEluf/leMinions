# Executor: minion marker. Argument: level (1-5). Sets level and the XP of that level.
# Lowering is refused while an upgrade sits in a slot that the new level would lock.
scoreboard players set #admin_found leMinions.temp 1
scoreboard players set #admin_locked leMinions.temp 0
$scoreboard players set #lv_new leMinions.temp $(level)
execute if score #lv_new leMinions.temp matches ..1 if data entity @s data.leMinions.ui.upgrades.2 run scoreboard players set #admin_locked leMinions.temp 1
execute if score #lv_new leMinions.temp matches ..2 if data entity @s data.leMinions.ui.upgrades.11 run scoreboard players set #admin_locked leMinions.temp 1
execute if score #lv_new leMinions.temp matches ..3 if data entity @s data.leMinions.ui.upgrades.20 run scoreboard players set #admin_locked leMinions.temp 1
execute if score #admin_locked leMinions.temp matches 1 run return run tellraw @a[tag=leMinions.admin_now] {text:"[Admin] Remove the upgrades of the slots that level would lock first.",color:"red"}
$data modify entity @s data.leMinions.level set value $(level)
scoreboard players set #admin_xp leMinions.temp 0
execute if score #lv_new leMinions.temp matches 2 run scoreboard players operation #admin_xp leMinions.temp = #xp_2 leMinions.temp
execute if score #lv_new leMinions.temp matches 3 run scoreboard players operation #admin_xp leMinions.temp = #xp_3 leMinions.temp
execute if score #lv_new leMinions.temp matches 4 run scoreboard players operation #admin_xp leMinions.temp = #xp_4 leMinions.temp
execute if score #lv_new leMinions.temp matches 5 run scoreboard players operation #admin_xp leMinions.temp = #xp_5 leMinions.temp
execute store result entity @s data.leMinions.xp int 1 run scoreboard players get #admin_xp leMinions.temp
data modify entity @s data.leMinions.xp_rem set value 0
function le_minions:minions/level/apply
tag @s add leMinions.ui_dirty
function le_minions:minions/display/state
$tellraw @a[tag=leMinions.admin_now] {text:"[Admin] Level set to $(level).",color:"green"}

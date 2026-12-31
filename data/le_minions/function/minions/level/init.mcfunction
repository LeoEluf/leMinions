# Executor: minion marker. Runs at install and once for markers placed before levels existed.
# No level_schema (old marker, or an egg made before levels) means level 4: same speed as before.
# A marker that already has level_schema is never reset.
execute unless data entity @s data.leMinions.level_schema run data modify entity @s data.leMinions merge value {level:4,xp:0,xp_rem:0}
data modify entity @s data.leMinions.level_schema set value "1"
execute unless data entity @s data.leMinions.level run data modify entity @s data.leMinions.level set value 1
execute unless data entity @s data.leMinions.xp run data modify entity @s data.leMinions.xp set value 0
execute unless data entity @s data.leMinions.xp_rem run data modify entity @s data.leMinions.xp_rem set value 0
function le_minions:minions/level/reached
execute if score #lv_new leMinions.temp > #lv leMinions.temp store result entity @s data.leMinions.level int 1 run scoreboard players get #lv_new leMinions.temp
function le_minions:minions/level/floor
# Bonuses that came with the egg.
execute if data entity @s data.leMinions.perks run function le_minions:minions/perks/sum
function le_minions:minions/level/apply

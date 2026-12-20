# Executor: the admin player at their position. Arguments: list (all, t1..t4), color (shulker), name.
# Builds every egg of the list from the catalog into shulker boxes of 27. Boxes carry
# custom_data le_minions_admin_kit:"<list>".
execute unless entity @s[type=player] run return fail
execute unless score #transfer_ready leMinions.temp matches 1 run return fail
execute in minecraft:overworld unless block 99999 -64 99999 minecraft:yellow_shulker_box run return fail
$data modify storage le_minions:stats admin_kit set value {list:"$(list)",color:"$(color)",name:"$(name)",box:[]}
$data modify storage le_minions:stats admin_kit.queue set from storage le_minions:stats admin.list.$(list)
function le_minions:minions/admin/kit/next
tellraw @s ["",{text:"[Admin] ",color:"gold"},{nbt:"admin_kit.name",storage:"le_minions:stats",interpret:true},{text:" kit received.",color:"gray"}]

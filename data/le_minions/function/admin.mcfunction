# Operators only: /function le_minions:admin
# Opens the admin dialog. Every action button runs a /function, so the game refuses players without operator
# permission. The "Back" button runs this function again.
execute unless entity @s[type=player] run return fail
execute unless score #transfer_ready leMinions.temp matches 1 run return fail
execute unless score @s leMinions.admin_level matches 1..5 run scoreboard players set @s leMinions.admin_level 1
function le_minions:minions/admin/menu

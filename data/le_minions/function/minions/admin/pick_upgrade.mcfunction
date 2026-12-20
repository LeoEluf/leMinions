# Executor: the admin player. #admin = trigger value (2000 + index in admin.upg).
scoreboard players remove #admin leMinions.temp 2000
execute store result storage le_minions:stats admin_pick.i int 1 run scoreboard players get #admin leMinions.temp
function le_minions:minions/admin/pick_upgrade_at with storage le_minions:stats admin_pick

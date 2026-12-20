$execute unless data storage le_minions:stats admin.list.all[$(i)] run return fail
$data modify storage le_minions:stats admin_entry set from storage le_minions:stats admin.list.all[$(i)]
execute store success score #admin_given leMinions.temp run function le_minions:minions/admin/give with storage le_minions:stats admin_entry
execute if score #admin_given leMinions.temp matches 1 run function le_minions:minions/admin/given with storage le_minions:stats admin_entry

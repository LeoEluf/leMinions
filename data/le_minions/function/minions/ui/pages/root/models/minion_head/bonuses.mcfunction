# Executor: minion marker with bonuses. The ones that are not part of the time or storage lines.
execute if data entity @s data.leMinions.bonus.yield run function le_minions:minions/ui/pages/root/models/minion_head/bonus_yield with entity @s data.leMinions.bonus
execute if data entity @s data.leMinions.bonus.event run function le_minions:minions/ui/pages/root/models/minion_head/bonus_event with entity @s data.leMinions.bonus
execute if data entity @s data.leMinions.bonus.xp run function le_minions:minions/ui/pages/root/models/minion_head/bonus_xp with entity @s data.leMinions.bonus
execute if data entity @s data.leMinions.bonus.mob_xp run function le_minions:minions/ui/pages/root/models/minion_head/bonus_mob_xp with entity @s data.leMinions.bonus

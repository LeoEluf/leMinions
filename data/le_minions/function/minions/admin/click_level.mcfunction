# Dialog buttons that read the "Egg level" option. Arguments: v (button value), level (1-5).
$scoreboard players set @s leMinions.admin_level $(level)
$function le_minions:minions/admin/click {v:$(v)}

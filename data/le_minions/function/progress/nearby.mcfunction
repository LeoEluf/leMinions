# Executor: minion marker. Argument: adv. Automatic work belongs to no one: every player within 16 blocks gets it.
$execute at @s run advancement grant @a[distance=..16] only le_minions:progress/$(adv)

# Executor: minion marker. Argument k: full, blk or exp. Players within 16 blocks who want this alert get it queued.
$execute at @s as @a[distance=..16,tag=!leMinions.mute_a_$(k)] run function le_minions:panel/alerts/add {k:"$(k)"}

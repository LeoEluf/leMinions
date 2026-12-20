# Only while something is queued: at most one combined actionbar per player every 2 seconds.
scoreboard players set #al_pending leMinions.temp 0
execute store result score #now leMinions.temp run time query gametime
execute as @a[tag=leMinions.al] run function le_minions:panel/alerts/show

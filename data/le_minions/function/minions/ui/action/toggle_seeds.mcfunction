# DISABLED 2026-12-19: discarding seeds is now only the discard_seeds_saplings upgrade.
# Heads drawn before this change may still carry the command, so it does nothing.
return fail
#execute unless data entity @s data.leMinions.stats.seed_item unless data entity @s data.leMinions{type:"3",material:"wheat"} run return 0
# While the upgrade is installed the saved preference is kept untouched.
#execute if function le_minions:minions/upgrades/effects/discard_seeds_saplings/active run return run execute as @p[tag=this_player] at @s run function le_minions:sound/deny
#execute if data entity @s data.leMinions{ignore_seeds:1b} run return run function le_minions:minions/ui/action/seeds_on
#execute as @p[tag=this_player] at @s run function le_minions:sound/toggle_off
data modify entity @s data.leMinions.ignore_seeds set value 1b
#scoreboard players reset @s leMinions.capacity
#tag @s add leMinions.ui_dirty

# Executor: mob minion marker. Safe to repeat: hunt/body summons the entities again.
function le_minions:minions/work/hunt/despawn
function le_minions:bootstrap/update/changes/stats with entity @s data.leMinions
tag @s add leMinions.ui_dirty

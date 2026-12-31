# Executor: minion marker at its own position, when the holographic plan runs out (or the minion is being removed).
tag @s remove leMinions.holo
execute if entity @s[tag=!leMinions.removing] run tag @s add leMinions.ui_dirty
execute if entity @s[tag=!leMinions.removing] run function le_minions:minions/holo/sound/end
function le_minions:minions/holo/restore_display

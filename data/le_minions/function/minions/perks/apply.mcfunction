# Executor: minion marker. Recomputes the sum and everything that depends on it.
function le_minions:minions/perks/sum
function le_minions:minions/level/apply
tag @s add leMinions.ui_dirty
tag @s add leMinions.reg_dirty

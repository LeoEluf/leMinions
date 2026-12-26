# Executor: fishing minion marker without enough water. Nothing is lost: a line already cast is reeled in later.
# Uses the "no space" state of the grid minions (display.space), with its own text. Looks again after 5 seconds.
execute unless data entity @s data.leMinions.display{space:1} run function le_minions:minions/work/get_grid/space/not_enough
function le_minions:minions/work/fish/dry_text
scoreboard players set @s leMinions.timer 100
tag @s add leMinions.ui_dirty

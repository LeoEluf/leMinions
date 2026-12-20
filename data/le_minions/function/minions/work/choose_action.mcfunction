# Executor: minion marker of type 1 or 2. Lists come from get_grid in this same tick.
# Rule:
# - The phase (data.leMinions.work_phase) picks the action: prepare = place, harvest = break (up to two).
#   It changes by occupancy of the usable cells (work/phase/update), counted before any cell is skipped.
# - Skip the last changed cell (data.leMinions.last_work, copied to get_grid.last) when another cell
#   offers the same action; an action whose only target is that cell yields to the other action.
# - The phase action has no target: do the other one (a single break, never a batch).
#   None possible: nothing to do here (get_grid already shows "Not enough space" when no cell is usable).
function le_minions:minions/work/phase/update
execute if data storage le_minions:stats get_grid.last run function le_minions:minions/work/avoid_last with storage le_minions:stats get_grid.last

execute if data entity @s data.leMinions{work_phase:"harvest"} if data storage le_minions:stats get_grid.harvest[0] run return run function le_minions:minions/work/phase/harvest
execute if data entity @s data.leMinions{work_phase:"harvest"} run return run function le_minions:minions/work/get_work {list:"place",work:"place"}
execute if data storage le_minions:stats get_grid.place[0] run return run function le_minions:minions/work/get_work {list:"place",work:"place"}
return run function le_minions:minions/work/get_work {list:"harvest",work:"break"}

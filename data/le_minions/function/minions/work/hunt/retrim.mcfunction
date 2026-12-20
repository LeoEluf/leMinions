# Executor: hunter minion, after its upgrades change. The work cycle pauses while storage is full, so extra mobs are
# removed right away (a mob holding rolled loot is kept).
# More Mobs also changes the action time; the running step keeps its proportion.
function le_minions:minions/work/area/retime
function le_minions:minions/work/hunt/limit
function le_minions:minions/work/hunt/trim

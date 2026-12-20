# Executor: mob minion marker. Green = a mob can appear there (at this level or one below), yellow = it cannot.
function le_minions:minions/work/hunt/shape
data modify storage le_minions:stats get_grid set value {y:0,check:"hunt",cell:"holo/hunt/cell"}
function le_minions:minions/work/area/scan

# Runs the smelter effect and sets #smelt_used to 1 when it changed reward.id.
data modify storage le_minions:stats progress_before set from storage le_minions:stats reward.id
function le_minions:minions/upgrades/effects/smelter/apply
execute store success score #smelt_used leMinions.temp run data modify storage le_minions:stats progress_before set from storage le_minions:stats reward.id

# Runs the silk_touch effect and sets #silk_used to 1 when it changed reward.id.
data modify storage le_minions:stats progress_before set from storage le_minions:stats reward.id
function le_minions:minions/upgrades/effects/silk_touch/apply
execute store success score #silk_used leMinions.temp run data modify storage le_minions:stats progress_before set from storage le_minions:stats reward.id

# Executor: minion marker building the root mask. Slot 14: a milestone prize, a level choice, or the bonuses already earned.
function le_minions:minions/milestones/read
execute if score #ms_pend leMinions.temp matches 1.. run return run function le_minions:minions/ui/pages/root/models/perks/prize
function le_minions:minions/perks/pending
execute if score #pending leMinions.temp matches 1.. run return run function le_minions:minions/ui/pages/root/models/perks/choice
function le_minions:minions/ui/pages/root/models/perks/summary

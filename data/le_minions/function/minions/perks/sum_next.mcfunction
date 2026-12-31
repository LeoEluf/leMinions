execute unless data storage le_minions:stats perk_queue[0] run return 0
data modify storage le_minions:stats perk_v set value {}
function le_minions:minions/perks/lookup with storage le_minions:stats perk_queue[0]
function le_minions:minions/perks/add {k:"storage"}
function le_minions:minions/perks/add {k:"speed"}
function le_minions:minions/perks/add {k:"yield"}
function le_minions:minions/perks/add {k:"event"}
function le_minions:minions/perks/add {k:"xp"}
function le_minions:minions/perks/add {k:"mob_xp"}
function le_minions:minions/perks/add {k:"rare"}
function le_minions:minions/perks/add {k:"stacks"}
function le_minions:minions/perks/add {k:"mobs"}
data remove storage le_minions:stats perk_queue[0]
function le_minions:minions/perks/sum_next

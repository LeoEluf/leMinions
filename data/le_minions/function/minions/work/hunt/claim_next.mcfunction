execute unless data storage le_minions:stats hunt_claim[0] run return 0
function le_minions:minions/work/hunt/claim_at with storage le_minions:stats hunt_claim[0]
data remove storage le_minions:stats hunt_claim[0]
function le_minions:minions/work/hunt/claim_next

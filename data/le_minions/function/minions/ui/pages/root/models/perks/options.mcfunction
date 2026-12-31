# One line per option.
execute unless data storage le_minions:ui perk_opts[0] run return 0
function le_minions:minions/ui/pages/root/models/perks/lookup with storage le_minions:ui perk_opts[0]
function le_minions:minions/ui/pages/root/models/perks/option with storage le_minions:ui perk
data remove storage le_minions:ui perk_opts[0]
function le_minions:minions/ui/pages/root/models/perks/options

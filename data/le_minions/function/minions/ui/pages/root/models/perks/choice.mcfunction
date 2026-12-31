# Click marks the next option, a right click asks to keep the marked one, and the same slot confirms (ui/confirm/, id "perk").
function le_minions:minions/perks/offer/ensure
data modify storage le_minions:ui perk_show set value {i:0}
data modify storage le_minions:ui perk_show.i set from entity @s data.leMinions.offer.i
data modify storage le_minions:ui perk_show.lv set from entity @s data.leMinions.offer.lv
data modify storage le_minions:ui perk_show.src set from entity @s data.leMinions.offer.src
execute store result storage le_minions:ui perk_show.left int 1 run scoreboard players get #pending leMinions.temp
function le_minions:minions/ui/pages/root/models/perks/marked with storage le_minions:ui perk_show
function le_minions:minions/ui/pages/root/models/perks/lookup with storage le_minions:ui perk_show
data modify storage le_minions:ui perk_show.name set from storage le_minions:ui perk.name
data modify storage le_minions:ui perk_show.text set from storage le_minions:ui perk.text
execute if data entity @s data.leMinions.ui{confirm:"perk"} run return run function le_minions:minions/ui/pages/root/models/perks/confirm with storage le_minions:ui perk_show
function le_minions:minions/ui/pages/root/models/perks/item with storage le_minions:ui perk_show
data modify storage le_minions:ui perk_opts set from entity @s data.leMinions.offer.opts
function le_minions:minions/ui/pages/root/models/perks/options
data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore" append value ' '
data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore" append value '§e▶ §7Click: next option'
data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore" append value '§e▶ §7Right-click: choose it'
execute if score #pending leMinions.temp matches 2.. run function le_minions:minions/ui/pages/root/models/perks/left with storage le_minions:ui perk_show
data remove storage le_minions:ui perk_opts
data remove storage le_minions:ui perk

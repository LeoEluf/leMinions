# Executor: minion marker, positioned at the barrel. A real stack was placed in slot 12 by this_player.
# Only the picture of the minion changes. State: data.leMinions.look = {hat, tool: exact stacks; color, dye}.
# One unit is used; the rest, or a refused stack, stays in the input queue and goes back whole.
data modify storage le_minions:stats look set value {}
data modify storage le_minions:stats look.stack set from block ~ ~ ~ Items[{Slot:12b}]
execute if items block ~ ~ ~ container.12 #minecraft:dyes run return run function le_minions:minions/look/dye with storage le_minions:stats look.stack
execute if items block ~ ~ ~ container.12 #le_minions:look/hat run return run function le_minions:minions/look/equip {part:"hat"}
execute if items block ~ ~ ~ container.12 #le_minions:look/tool run return run function le_minions:minions/look/equip {part:"tool"}
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/deny
title @a[tag=this_player,limit=1] actionbar {text:"✖ Use a dye, a hat or a tool here.",color:"yellow"}
return fail

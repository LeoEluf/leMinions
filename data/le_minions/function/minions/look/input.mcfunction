# Executor: minion marker, positioned at the barrel. A real stack was placed in slot 21 by this_player.
# Only the picture of the minion changes. State: data.leMinions.look = {hat, tool: exact stacks; color, dye; nick: text}.
# One unit is used; the rest, or a refused stack, stays in the input queue and goes back whole.
data modify storage le_minions:stats look set value {}
data modify storage le_minions:stats look.stack set from block ~ ~ ~ Items[{Slot:21b}]
execute if items block ~ ~ ~ container.21 #minecraft:dyes run return run function le_minions:minions/look/dye with storage le_minions:stats look.stack
execute if items block ~ ~ ~ container.21 #le_minions:look/hat run return run function le_minions:minions/look/equip {part:"hat"}
execute if items block ~ ~ ~ container.21 #le_minions:look/tool run return run function le_minions:minions/look/equip {part:"tool"}
execute if items block ~ ~ ~ container.21 minecraft:name_tag[minecraft:custom_name] run return run function le_minions:minions/look/nick
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/deny
execute if items block ~ ~ ~ container.21 minecraft:name_tag run return run title @a[tag=this_player,limit=1] actionbar {text:"✖ Rename the name tag in an anvil first.",color:"yellow"}
title @a[tag=this_player,limit=1] actionbar {text:"✖ Use a dye, a hat, a tool or a renamed name tag here.",color:"yellow"}
return fail

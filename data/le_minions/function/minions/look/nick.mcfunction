# Executor: minion marker, positioned at the barrel. A renamed name tag was placed in slot 21: it becomes the nickname and is used up.
execute if score .nametag leMinions.config matches 0 run return run title @a[tag=this_player,limit=1] actionbar {text:"Names are off in this world: /trigger leMinions.config, Visual.",color:"yellow"}
scoreboard players set #look_new leMinions.temp 0
execute store success score #look_new leMinions.temp run data modify entity @s data.leMinions.look.nick set from storage le_minions:stats look.stack.components."minecraft:custom_name"
execute unless score #look_new leMinions.temp matches 1 run return run title @a[tag=this_player,limit=1] actionbar {text:"The minion already has this name.",color:"yellow"}
function le_minions:minions/display/state
return run function le_minions:minions/look/used

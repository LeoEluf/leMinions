# Executor: fishing minion marker. The catch comes from the cell where the line was cast.
data modify storage le_minions:stats final_block set value {work:"reel",animation:"break"}
data modify storage le_minions:stats final_block.x set from entity @s data.leMinions.fish.x
data modify storage le_minions:stats final_block.y set from entity @s data.leMinions.fish.y
data modify storage le_minions:stats final_block.z set from entity @s data.leMinions.fish.z
data modify storage le_minions:stats final_block.sound set from entity @s data.leMinions.stats.sounds.reel
function le_minions:minions/work/finish/choose with storage le_minions:stats final_block

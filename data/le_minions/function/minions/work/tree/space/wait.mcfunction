# Executor: wood minion marker. #tree_space: 2 not loaded, 3 no soil, 4 blocked, 5 claimed by another minion.
execute if score #tree_space leMinions.temp matches 2 run return run function le_minions:minions/work/tree/waiting/wait {code:2,text:"§e◐ Tree spot not loaded"}
execute if score #tree_space leMinions.temp matches 3 run return run function le_minions:minions/work/tree/waiting/wait {code:3,text:"§c✖ Tree spot needs soil"}
execute if score #tree_space leMinions.temp matches 5 run return run function le_minions:minions/work/tree/waiting/wait {code:5,text:"§e◐ Tree spot already in use"}
return run function le_minions:minions/work/tree/waiting/wait {code:4,text:"§c✖ Tree spot blocked"}

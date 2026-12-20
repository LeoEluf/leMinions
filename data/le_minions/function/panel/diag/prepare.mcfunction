# Texts of the current row, for the list and the details.
data modify storage le_minions:panel row.state set value {text:"Working",color:"green"}
execute if score #st leMinions.temp matches 1 run data modify storage le_minions:panel row.state set value {text:"Working",color:"green"}
execute if score #why leMinions.temp matches 1 run data modify storage le_minions:panel row.state set value {text:"Turned off",color:"yellow"}
execute if score #why leMinions.temp matches 2 run data modify storage le_minions:panel row.state set value {text:"Paused (panel)",color:"yellow"}
execute if score #why leMinions.temp matches 3 run data modify storage le_minions:panel row.state set value {text:"Paused (Peaceful)",color:"yellow"}
execute if score #st leMinions.temp matches 3 run data modify storage le_minions:panel row.state set value {text:"Full",color:"red"}
execute if score #st leMinions.temp matches 4 run data modify storage le_minions:panel row.state set value {text:"Blocked",color:"red"}
data modify storage le_minions:panel row.where set value ""
execute if data storage le_minions:panel row{dim:"the_nether"} run data modify storage le_minions:panel row.where set value " (Nether)"
execute if data storage le_minions:panel row{dim:"the_end"} run data modify storage le_minions:panel row.where set value " (End)"
execute if data storage le_minions:panel row{dim:"other"} run data modify storage le_minions:panel row.where set value " (other)"
data modify storage le_minions:panel row.xmark set value ""
execute if score #xp leMinions.temp matches 1 run data modify storage le_minions:panel row.xmark set value " · export error"
data modify storage le_minions:panel row.far set value ""
execute if data storage le_minions:panel row{live:0b} run data modify storage le_minions:panel row.far set value " · unloaded"
execute store result score #id leMinions.temp run data get storage le_minions:panel row.id
execute store result storage le_minions:panel row.det int 1 run scoreboard players add #id leMinions.temp 200000
execute store result storage le_minions:panel row.loc int 1 run scoreboard players add #id leMinions.temp 100000
scoreboard players remove #id leMinions.temp 300000

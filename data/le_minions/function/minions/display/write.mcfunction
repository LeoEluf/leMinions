# Executor: minion marker. The only place that writes the text above a minion: message on top, name below.
# storage le_minions:stats disp.msg = message ("" = none); #disp_time = ticks until display/state takes over (0 = stays).
data modify storage le_minions:stats disp.out set value [{text:""}]
execute unless data storage le_minions:stats disp{msg:""} run data modify storage le_minions:stats disp.out append value {text:""}
execute unless data storage le_minions:stats disp{msg:""} run data modify storage le_minions:stats disp.out[-1].text set from storage le_minions:stats disp.msg
# A waiting level choice or milestone prize (tags from perks/sync) shows while there is nothing else to say.
execute if data storage le_minions:stats disp{msg:""} if entity @s[tag=leMinions.choice] if score .text_display leMinions.config matches 1 run data modify storage le_minions:stats disp.out append value {text:"★ Choice waiting",color:"gold"}
execute if data storage le_minions:stats disp{msg:""} if entity @s[tag=leMinions.prize,tag=!leMinions.choice] if score .text_display leMinions.config matches 1 run data modify storage le_minions:stats disp.out append value {text:"✦ Prize waiting",color:"gold"}
execute if score .nametag leMinions.config matches 1.. run function le_minions:minions/display/name
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
execute at @s as @e[type=text_display,tag=leMinions.minion_display,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run function le_minions:minions/display/put
data remove storage le_minions:stats disp

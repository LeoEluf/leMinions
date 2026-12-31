# Executor: minion marker. Name line: nickname (data.leMinions.look.nick) or type; .nametag 2 adds the level.
execute if data storage le_minions:stats disp.out[1] run data modify storage le_minions:stats disp.out append value {text:"\n"}
data modify storage le_minions:stats disp.out append value {text:"",color:"aqua",extra:[""]}
data modify storage le_minions:stats disp.out[-1].extra[0] set from entity @s data.leMinions.stats.name
# Copied as data, never through a macro: any character is safe.
execute if data entity @s data.leMinions.look.nick run data modify storage le_minions:stats disp.out[-1].extra[0] set from entity @s data.leMinions.look.nick
# Diamond milestone: frame around the name.
execute if data entity @s data.leMinions.perks[{src:"m4"}] run data modify storage le_minions:stats disp.out insert -2 value {text:"◆ ",color:"white"}
execute if data entity @s data.leMinions.perks[{src:"m4"}] run data modify storage le_minions:stats disp.out append value {text:" ◆",color:"white"}
execute unless score .nametag leMinions.config matches 2 run return 0
execute unless data entity @s data.leMinions.level run return 0
data modify storage le_minions:stats disp.out append value {text:" ★",color:"gold"}
data modify storage le_minions:stats disp.out append value {text:"",color:"gold"}
data modify storage le_minions:stats disp.out[-1].text set string entity @s data.leMinions.level

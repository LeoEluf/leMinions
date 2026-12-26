# Executor: fishing minion marker. Reads #fish_water and #fish_min (work/fish/scan).
data modify storage le_minions:stats fish_text set value {}
execute store result storage le_minions:stats fish_text.n int 1 run scoreboard players get #fish_water leMinions.temp
execute store result storage le_minions:stats fish_text.min int 1 run scoreboard players get #fish_min leMinions.temp
function le_minions:minions/work/fish/dry_line with storage le_minions:stats fish_text

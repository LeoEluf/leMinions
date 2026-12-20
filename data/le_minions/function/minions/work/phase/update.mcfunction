# Executor: minion marker. Usable cells = the ones get_grid listed: empty (place) plus filled (harvest).
# Player blocks, the barrel, cells of another minion and unloaded cells are in neither list.
# >= fill_pct: harvest. <= drain_pct: prepare. In between: keep the stored phase; without one (new or older
# minion) start preparing.
scoreboard players set #ph_empty leMinions.temp 0
scoreboard players set #ph_full leMinions.temp 0
execute store result score #ph_empty leMinions.temp if data storage le_minions:stats get_grid.place[]
execute store result score #ph_full leMinions.temp if data storage le_minions:stats get_grid.harvest[]
scoreboard players operation #ph_use leMinions.temp = #ph_full leMinions.temp
scoreboard players operation #ph_use leMinions.temp += #ph_empty leMinions.temp
execute unless score #ph_use leMinions.temp matches 1.. run return 0

execute store result score #ph_high leMinions.temp run data get storage le_minions:stats routine.fill_pct
execute store result score #ph_low leMinions.temp run data get storage le_minions:stats routine.drain_pct
scoreboard players operation #ph_high leMinions.temp *= #ph_use leMinions.temp
scoreboard players operation #ph_low leMinions.temp *= #ph_use leMinions.temp
scoreboard players operation #ph_occ leMinions.temp = #ph_full leMinions.temp
scoreboard players operation #ph_occ leMinions.temp *= #100 leMinions.temp

scoreboard players set #ph_new leMinions.temp 0
execute if data entity @s data.leMinions{work_phase:"harvest"} run scoreboard players set #ph_new leMinions.temp 1
execute if score #ph_occ leMinions.temp <= #ph_low leMinions.temp run scoreboard players set #ph_new leMinions.temp 0
execute if score #ph_occ leMinions.temp >= #ph_high leMinions.temp run scoreboard players set #ph_new leMinions.temp 1

# Write only on change; the menu shows the phase.
execute if score #ph_new leMinions.temp matches 1 unless data entity @s data.leMinions{work_phase:"harvest"} run return run function le_minions:minions/work/phase/set {phase:"harvest"}
execute if score #ph_new leMinions.temp matches 0 unless data entity @s data.leMinions{work_phase:"prepare"} run function le_minions:minions/work/phase/set {phase:"prepare"}

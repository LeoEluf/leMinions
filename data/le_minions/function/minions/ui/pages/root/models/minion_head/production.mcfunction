# Executor: minion marker. Head view "stats": action time and storage, each with its breakdown.
# Shown values close: base - fuel - area - bonuses = action; level capacity + upgrades + bonuses = storage.
data modify storage le_minions:ui head.stat set value {}
function le_minions:minions/level/table
execute store result score #h_base leMinions.temp run data get entity @s data.leMinions.stats.time_action 10
scoreboard players operation #h_base leMinions.temp *= #lv_mult leMinions.temp
scoreboard players operation #h_base leMinions.temp /= #100 leMinions.temp
scoreboard players set #h_eff leMinions.temp 0
execute store result score #h_eff leMinions.temp run data get entity @s data.leMinions.efficiency
scoreboard players operation #h_mid leMinions.temp = #h_eff leMinions.temp
scoreboard players operation #h_mid leMinions.temp *= #h_base leMinions.temp
scoreboard players operation #h_mid leMinions.temp /= #100 leMinions.temp
scoreboard players operation #h_fuel leMinions.temp = #h_mid leMinions.temp
scoreboard players operation #h_mid leMinions.temp = #h_base leMinions.temp
scoreboard players operation #h_mid leMinions.temp -= #h_fuel leMinions.temp
execute store result score #h_final leMinions.temp run data get entity @s data.leMinions.time_action 10
# Time before the bonuses (perks/time keeps what they saved).
scoreboard players set #h_pre leMinions.temp 0
execute if data entity @s data.leMinions.bonus.time store result score #h_pre leMinions.temp run data get entity @s data.leMinions.bonus.time
scoreboard players operation #h_pre leMinions.temp += #h_final leMinions.temp
# Tenths of a tick -> tenths of a second, rounding half up; the parts are differences of rounded values.
scoreboard players add #h_base leMinions.temp 10
scoreboard players operation #h_base leMinions.temp /= #20 leMinions.temp
scoreboard players add #h_mid leMinions.temp 10
scoreboard players operation #h_mid leMinions.temp /= #20 leMinions.temp
scoreboard players add #h_final leMinions.temp 10
scoreboard players operation #h_final leMinions.temp /= #20 leMinions.temp
scoreboard players add #h_pre leMinions.temp 10
scoreboard players operation #h_pre leMinions.temp /= #20 leMinions.temp
# Without an area or More Mobs upgrade the only modifier is fuel.
execute unless data entity @s data.leMinions.area.time_pct unless function le_minions:minions/upgrades/effects/more_mobs/active run scoreboard players operation #h_mid leMinions.temp = #h_pre leMinions.temp
scoreboard players operation #h_fuel leMinions.temp = #h_base leMinions.temp
scoreboard players operation #h_fuel leMinions.temp -= #h_mid leMinions.temp
scoreboard players operation #h_area leMinions.temp = #h_mid leMinions.temp
scoreboard players operation #h_area leMinions.temp -= #h_pre leMinions.temp
scoreboard players operation #h_perk leMinions.temp = #h_pre leMinions.temp
scoreboard players operation #h_perk leMinions.temp -= #h_final leMinions.temp
execute store result storage le_minions:ui head.stat.n float 0.1 run scoreboard players get #h_perk leMinions.temp
data modify storage le_minions:ui head.stat.perk set string storage le_minions:ui head.stat.n 0 -1
execute store result storage le_minions:ui head.stat.n float 0.1 run scoreboard players get #h_base leMinions.temp
data modify storage le_minions:ui head.stat.base set string storage le_minions:ui head.stat.n 0 -1
execute store result storage le_minions:ui head.stat.n float 0.1 run scoreboard players get #h_fuel leMinions.temp
data modify storage le_minions:ui head.stat.fuel set string storage le_minions:ui head.stat.n 0 -1
execute store result storage le_minions:ui head.stat.n float 0.1 run scoreboard players get #h_area leMinions.temp
data modify storage le_minions:ui head.stat.area set string storage le_minions:ui head.stat.n 0 -1
execute store result storage le_minions:ui head.stat.n float 0.1 run scoreboard players get #h_final leMinions.temp
data modify storage le_minions:ui head.stat.final set string storage le_minions:ui head.stat.n 0 -1
# Storage: level capacity plus what the two storage slots add.
execute store result score #h_max leMinions.temp run data get entity @s data.leMinions.max_storage
scoreboard players operation #h_up leMinions.temp = #h_max leMinions.temp
scoreboard players operation #h_up leMinions.temp -= #lv_cap leMinions.temp
scoreboard players set #h_bag leMinions.temp 0
execute if data entity @s data.leMinions.bonus.storage store result score #h_bag leMinions.temp run data get entity @s data.leMinions.bonus.storage
scoreboard players operation #h_up leMinions.temp -= #h_bag leMinions.temp
execute store result storage le_minions:ui head.stat.bag int 1 run scoreboard players get #h_bag leMinions.temp
scoreboard players set #h_s1 leMinions.temp 0
execute store result score #h_s1 leMinions.temp run data get entity @s data.leMinions.ui.upgrades.1.storage
scoreboard players set #h_s2 leMinions.temp 0
execute store result score #h_s2 leMinions.temp run data get entity @s data.leMinions.ui.upgrades.2.storage
execute if score #h_s1 leMinions.temp matches 0 run scoreboard players operation #h_s1 leMinions.temp >< #h_s2 leMinions.temp
# If the slots do not add up to the real capacity, show only the real difference.
scoreboard players operation #h_sum leMinions.temp = #h_s1 leMinions.temp
scoreboard players operation #h_sum leMinions.temp += #h_s2 leMinions.temp
execute unless score #h_sum leMinions.temp = #h_up leMinions.temp run scoreboard players operation #h_s1 leMinions.temp = #h_up leMinions.temp
execute unless score #h_sum leMinions.temp = #h_up leMinions.temp run scoreboard players set #h_s2 leMinions.temp 0
execute store result score #h_used leMinions.temp run data get entity @s data.leMinions.item_count
execute store result storage le_minions:ui head.stat.cap int 1 run scoreboard players get #lv_cap leMinions.temp
execute store result storage le_minions:ui head.stat.s1 int 1 run scoreboard players get #h_s1 leMinions.temp
execute store result storage le_minions:ui head.stat.s2 int 1 run scoreboard players get #h_s2 leMinions.temp
execute store result storage le_minions:ui head.stat.max int 1 run scoreboard players get #h_max leMinions.temp
execute store result storage le_minions:ui head.stat.used int 1 run scoreboard players get #h_used leMinions.temp
function le_minions:minions/ui/pages/root/models/minion_head/time_line with storage le_minions:ui head.stat
execute if score #h_fuel leMinions.temp matches 1.. run function le_minions:minions/ui/pages/root/models/minion_head/time_fuel with storage le_minions:ui head.stat
execute if score #h_fuel leMinions.temp matches 1.. if score #h_area leMinions.temp matches 1.. run function le_minions:minions/ui/pages/root/models/minion_head/time_area with storage le_minions:ui head.stat
execute unless score #h_fuel leMinions.temp matches 1.. if score #h_area leMinions.temp matches 1.. run function le_minions:minions/ui/pages/root/models/minion_head/time_area_only with storage le_minions:ui head.stat
execute if score #h_perk leMinions.temp matches 1.. run function le_minions:minions/ui/pages/root/models/minion_head/time_bonus with storage le_minions:ui head.stat
function le_minions:minions/ui/pages/root/models/minion_head/storage_line with storage le_minions:ui head.stat
execute if score #h_up leMinions.temp matches 1.. if score #h_s2 leMinions.temp matches 0 run function le_minions:minions/ui/pages/root/models/minion_head/storage_one with storage le_minions:ui head.stat
execute if score #h_s2 leMinions.temp matches 1.. run function le_minions:minions/ui/pages/root/models/minion_head/storage_two with storage le_minions:ui head.stat
execute if score #h_bag leMinions.temp matches 1.. run function le_minions:minions/ui/pages/root/models/minion_head/storage_bonus with storage le_minions:ui head.stat
data remove storage le_minions:ui head.stat

# Executor: mob minion marker building the root mask. Slot 23 (wood minions use it for the planting side).
data modify storage le_minions:ui mob_exp set value {n:0,max:0}
execute store result score #exp_bank leMinions.temp run data get entity @s data.leMinions.xp_bank
execute store result storage le_minions:ui mob_exp.n int 1 run scoreboard players get #exp_bank leMinions.temp
execute store result storage le_minions:ui mob_exp.max int 1 run scoreboard players get #exp_max leMinions.temp
scoreboard players operation #exp_half_n leMinions.temp = #exp_bank leMinions.temp
scoreboard players add #exp_half_n leMinions.temp 1
scoreboard players operation #exp_half_n leMinions.temp /= #2 leMinions.temp
execute store result storage le_minions:ui mob_exp.half int 1 run scoreboard players get #exp_half_n leMinions.temp
function le_minions:minions/ui/pages/root/models/mob_exp/item with storage le_minions:ui mob_exp
execute if score #exp_bank leMinions.temp matches 1.. run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:enchantment_glint_override" set value true
execute if score #exp_bank leMinions.temp >= #exp_max leMinions.temp run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§e◐ Full: new XP is not stored'
execute if score #exp_bank leMinions.temp matches ..0 run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§8Nothing stored yet'
execute if score #exp_bank leMinions.temp matches 1.. run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value ' '
execute if score #exp_bank leMinions.temp matches 1.. run function le_minions:minions/ui/pages/root/models/mob_exp/clicks with storage le_minions:ui mob_exp
data remove storage le_minions:ui mob_exp

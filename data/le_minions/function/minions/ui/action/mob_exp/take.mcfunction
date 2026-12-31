# Executor: mob minion marker; this_player is the validated clicker. Pays the bank to that player, or its
# larger half with #exp_half 1 (take_half). The paid part leaves the bank in this same call, so nothing is paid twice.
data modify storage le_minions:stats exp_pay set value {n:0}
execute store result score #exp_bank leMinions.temp run data get entity @s data.leMinions.xp_bank
execute unless score #exp_bank leMinions.temp matches 1.. run return run execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/deny
scoreboard players operation #exp_pay leMinions.temp = #exp_bank leMinions.temp
execute if score #exp_half leMinions.temp matches 1 run scoreboard players add #exp_pay leMinions.temp 1
execute if score #exp_half leMinions.temp matches 1 run scoreboard players operation #exp_pay leMinions.temp /= #2 leMinions.temp
execute store result storage le_minions:stats exp_pay.n int 1 run scoreboard players get #exp_pay leMinions.temp
scoreboard players set #exp_paid leMinions.temp 0
execute store result score #exp_paid leMinions.temp run function le_minions:minions/ui/action/mob_exp/pay with storage le_minions:stats exp_pay
execute unless score #exp_paid leMinions.temp matches 1 run return fail
scoreboard players operation #exp_bank leMinions.temp -= #exp_pay leMinions.temp
execute store result entity @s data.leMinions.xp_bank int 1 run scoreboard players get #exp_bank leMinions.temp
tag @s add leMinions.ui_dirty
function le_minions:minions/ui/action/mob_exp/text with storage le_minions:stats exp_pay
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/take_exp
return 1

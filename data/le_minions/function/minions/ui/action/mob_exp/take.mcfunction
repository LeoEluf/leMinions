# Executor: mob minion marker; this_player is the validated clicker. Pays the whole bank to that player.
# The bank is cleared in this same call, right after the payment, so a second click or player finds it empty.
data modify storage le_minions:stats exp_pay set value {n:0}
execute store result score #exp_bank leMinions.temp run data get entity @s data.leMinions.xp_bank
execute unless score #exp_bank leMinions.temp matches 1.. run return run execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/deny
execute store result storage le_minions:stats exp_pay.n int 1 run scoreboard players get #exp_bank leMinions.temp
scoreboard players set #exp_paid leMinions.temp 0
execute store result score #exp_paid leMinions.temp run function le_minions:minions/ui/action/mob_exp/pay with storage le_minions:stats exp_pay
execute unless score #exp_paid leMinions.temp matches 1 run return fail
data modify entity @s data.leMinions.xp_bank set value 0
tag @s add leMinions.ui_dirty
function le_minions:minions/ui/action/mob_exp/text with storage le_minions:stats exp_pay
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/take_exp
return 1

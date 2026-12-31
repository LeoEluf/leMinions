# Executor: minion marker at its new place, above an empty barrel.
execute if entity @s[tag=leMinions.hunter] run function le_minions:minions/work/hunt/init
scoreboard players operation #mv_who leMinions.temp = @s leMinions.move_by
execute as @a if score @s leMinions.player_id = #mv_who leMinions.temp run title @s actionbar {text:"✔ Minion moved",color:"green"}
function le_minions:minions/move/clear
# The menu at once: an empty barrel with an old snapshot would look like clicks.
function le_minions:minions/ui/pages/root/open
execute positioned ~ ~-1 ~ run function le_minions:minions/ui/refresh
tag @s add leMinions.reg_dirty
particle minecraft:happy_villager ~ ~.6 ~ .3 .4 .3 0 10 normal
function le_minions:sound/install

# Executor: owner marker. Arguments: n. Player damage #hunt_dmg on mob n.
scoreboard players set #hunt_owner leMinions.temp 1
execute if entity @s[tag=leMinions.removing] run return 0
execute if entity @s[tag=leMinions.power_off] run return run title @a[tag=leMinions.striker] actionbar {text:"This minion is turned off",color:"red"}
$execute unless data entity @s data.leMinions.hunt.mobs[{n:$(n)}] run return run function le_minions:minions/work/hunt/gone {n:$(n),effect:0}
$execute store result score #hunt_hp leMinions.temp run data get entity @s data.leMinions.hunt.mobs[{n:$(n)}].hp
scoreboard players operation #hunt_hp leMinions.temp -= #hunt_dmg leMinions.temp
execute if score #hunt_hp leMinions.temp matches ..0 unless score @s leMinions.capacity matches 0..1 run function le_minions:minions/storage/check
execute if score #hunt_hp leMinions.temp matches ..0 unless score @s leMinions.capacity matches 1 run return run title @a[tag=leMinions.striker] actionbar {text:"Storage full: collect the items first",color:"red"}
$execute if score #hunt_hp leMinions.temp matches ..0 run return run function le_minions:minions/work/hunt/kill {n:$(n)}
$execute store result entity @s data.leMinions.hunt.mobs[{n:$(n)}].hp int 1 run scoreboard players get #hunt_hp leMinions.temp
scoreboard players set #hit_accepted leMinions.temp 1
$data modify storage le_minions:stats hunt_e set from entity @s data.leMinions.hunt.mobs[{n:$(n)}]
data modify storage le_minions:stats hunt_a set from entity @s data.leMinions.stats
data modify storage le_minions:stats hunt_a merge from storage le_minions:stats hunt_e
$function le_minions:minions/work/hunt/select {n:$(n)}
tag @e[type=!minecraft:interaction,tag=leMinions.hunt_target,distance=..7] add leMinions.hunt_named
function le_minions:minions/work/hunt/label with storage le_minions:stats hunt_a
tag @e[tag=leMinions.hunt_named,distance=..7] remove leMinions.hunt_named
execute if score .mob_detail leMinions.config matches -1 run function le_minions:panel/mob_health with storage le_minions:stats hunt_a
execute at @e[type=minecraft:interaction,tag=leMinions.hunt_target,distance=..7,limit=1] run particle minecraft:damage_indicator ~ ~0.8 ~ 0.2 0.2 0.2 0.1 3
execute at @e[type=minecraft:interaction,tag=leMinions.hunt_target,distance=..7,limit=1] run function le_minions:minions/work/hunt/sound_hurt with entity @s data.leMinions.stats.sounds

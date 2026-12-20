# Positioned at the spot. The mob cannot be hurt, fed, milked or sheared: the hit box around it takes every click.
# IsChickenJockey stops egg laying. The empty loot table covers /kill. extra: size or equipment of the type.
$summon $(mob) ~ ~ ~ {NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,CanPickUpLoot:0b,IsChickenJockey:1b,DeathLootTable:"minecraft:empty",CustomNameVisible:1b,Rotation:[$(yaw)f,0f],Tags:["leMinions.hunt_part","leMinions.hunt_mob","leMinions.hunt_new"]}
summon minecraft:interaction ~ ~ ~ {response:1b,Tags:["leMinions.hunt_part","leMinions.hunt_box","leMinions.hunt_new"]}
$data merge entity @e[type=$(mob),tag=leMinions.hunt_new,distance=..1,limit=1] $(extra)
$data merge entity @e[type=minecraft:interaction,tag=leMinions.hunt_new,distance=..1,limit=1] {width:$(bw)f,height:$(bh)f}
scoreboard players operation @e[tag=leMinions.hunt_new,distance=..1] leMinions.id = @s leMinions.id
$scoreboard players set @e[tag=leMinions.hunt_new,distance=..1] leMinions.hunt_n $(n)
tag @e[type=!minecraft:interaction,tag=leMinions.hunt_new,distance=..1] add leMinions.hunt_named
function le_minions:minions/work/hunt/label with storage le_minions:stats hunt_a
tag @e[tag=leMinions.hunt_named,distance=..1] remove leMinions.hunt_named
$execute if score .sound leMinions.config matches 1 run playsound $(spawn_sound) neutral @a[distance=..20] ~ ~ ~ 0.6 1
tag @e[tag=leMinions.hunt_new,distance=..1] remove leMinions.hunt_new

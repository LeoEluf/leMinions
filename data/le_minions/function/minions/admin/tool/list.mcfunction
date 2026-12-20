# Executor: the admin player. Only minions in loaded chunks can be seen.
execute store result score #admin_count leMinions.temp if entity @e[type=marker,tag=leMinions.minion]
tellraw @s ["",{text:"[Admin] Loaded minions: ",color:"gold"},{score:{name:"#admin_count",objective:"leMinions.temp"}}]
tag @s add leMinions.admin_now
execute as @e[type=marker,tag=leMinions.minion] run tellraw @a[tag=leMinions.admin_now] ["",{text:" §8- "},{nbt:"data.leMinions.material",entity:"@s",interpret:true,color:"aqua"},{text:" §7lv §f"},{nbt:"data.leMinions.level",entity:"@s"},{text:" §7at §f"},{nbt:"Pos",entity:"@s"}]
tag @s remove leMinions.admin_now

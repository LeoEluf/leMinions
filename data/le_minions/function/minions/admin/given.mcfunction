$data modify storage le_minions:stats admin_name set from storage le_minions:stats $(type).$(material).name
tellraw @s ["",{text:"[Admin] ",color:"gold"},{nbt:"admin_name",storage:"le_minions:stats",interpret:true},{text:" §7Minion received."}]

# Dialog button: /function le_minions:minions/admin/click {v:N}. /function needs operator permission, and the game
# checks it on every click; that is the whole access control. Value ranges: 10-16 kits, 201-215 tools on the
# nearest minion, 1000+ one minion, 2000+ one upgrade.
execute unless entity @s[type=player] run return fail
execute unless score #transfer_ready leMinions.temp matches 1 run return fail
$scoreboard players set #admin leMinions.temp $(v)
execute if score #admin leMinions.temp matches 10 run return run function le_minions:minions/admin/kit/start {list:"all",color:"yellow",name:"All Minions"}
execute if score #admin leMinions.temp matches 11 run return run function le_minions:minions/admin/kit/start {list:"t1",color:"yellow",name:"Mining Minions"}
execute if score #admin leMinions.temp matches 12 run return run function le_minions:minions/admin/kit/start {list:"t2",color:"orange",name:"Gravity Minions"}
execute if score #admin leMinions.temp matches 13 run return run function le_minions:minions/admin/kit/start {list:"t3",color:"green",name:"Farming Minions"}
execute if score #admin leMinions.temp matches 14 run return run function le_minions:minions/admin/kit/start {list:"t4",color:"brown",name:"Tree Minions"}
execute if score #admin leMinions.temp matches 15 run return run function le_minions:minions/admin/kit/upgrades
execute if score #admin leMinions.temp matches 16 run return run function le_minions:minions/admin/kit/start {list:"t5",color:"red",name:"Mob Minions"}
execute if score #admin leMinions.temp matches 201 run return run function le_minions:minions/admin/tool/near {tool:"info",level:0}
execute if score #admin leMinions.temp matches 202 run return run function le_minions:minions/admin/tool/near {tool:"work",level:0}
execute if score #admin leMinions.temp matches 203 run return run function le_minions:minions/admin/tool/near {tool:"holo",level:0}
execute if score #admin leMinions.temp matches 204 run return run function le_minions:minions/admin/tool/list
execute if score #admin leMinions.temp matches 211 run return run function le_minions:minions/admin/tool/near {tool:"level",level:1}
execute if score #admin leMinions.temp matches 212 run return run function le_minions:minions/admin/tool/near {tool:"level",level:2}
execute if score #admin leMinions.temp matches 213 run return run function le_minions:minions/admin/tool/near {tool:"level",level:3}
execute if score #admin leMinions.temp matches 214 run return run function le_minions:minions/admin/tool/near {tool:"level",level:4}
execute if score #admin leMinions.temp matches 215 run return run function le_minions:minions/admin/tool/near {tool:"level",level:5}
execute if score #admin leMinions.temp matches ..999 run return fail
execute if score #admin leMinions.temp matches 2000.. run return run function le_minions:minions/admin/pick_upgrade
scoreboard players remove #admin leMinions.temp 1000
execute store result storage le_minions:stats admin_pick.i int 1 run scoreboard players get #admin leMinions.temp
function le_minions:minions/admin/pick_minion with storage le_minions:stats admin_pick

# Executor: the admin player at their position. One shulker box with every upgrade item, plus the Shulker Box
# storage upgrade loose (a shulker box cannot go inside another one).
execute unless entity @s[type=player] run return fail
execute unless score #transfer_ready leMinions.temp matches 1 run return fail
data modify storage le_minions:stats admin_kit set value {list:"upgrades",color:"purple",name:"All Upgrades",box:[]}
data modify storage le_minions:stats admin_kit.box append value {slot:0}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[0].item
data modify storage le_minions:stats admin_kit.box append value {slot:1}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[1].item
data modify storage le_minions:stats admin_kit.box append value {slot:2}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[2].item
data modify storage le_minions:stats admin_kit.box append value {slot:3}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[3].item
data modify storage le_minions:stats admin_kit.box append value {slot:4}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[4].item
data modify storage le_minions:stats admin_kit.box append value {slot:5}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[5].item
data modify storage le_minions:stats admin_kit.box append value {slot:6}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[6].item
data modify storage le_minions:stats admin_kit.box append value {slot:7}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[7].item
data modify storage le_minions:stats admin_kit.box append value {slot:8}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[8].item
data modify storage le_minions:stats admin_kit.box append value {slot:9}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[9].item
data modify storage le_minions:stats admin_kit.box append value {slot:10}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[10].item
data modify storage le_minions:stats admin_kit.box append value {slot:11}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[11].item
data modify storage le_minions:stats admin_kit.box append value {slot:12}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[12].item
data modify storage le_minions:stats admin_kit.box append value {slot:13}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[13].item
data modify storage le_minions:stats admin_kit.box append value {slot:14}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[14].item
data modify storage le_minions:stats admin_kit.box append value {slot:15}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[15].item
data modify storage le_minions:stats admin_kit.box append value {slot:16}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[16].item
data modify storage le_minions:stats admin_kit.box append value {slot:17}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[17].item
data modify storage le_minions:stats admin_kit.box append value {slot:18}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[19].item
data modify storage le_minions:stats admin_kit.box append value {slot:19}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[20].item
data modify storage le_minions:stats admin_kit.box append value {slot:20}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[21].item
data modify storage le_minions:stats admin_kit.box append value {slot:21}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[22].item
data modify storage le_minions:stats admin_kit.box append value {slot:22}
data modify storage le_minions:stats admin_kit.box[-1].item set from storage le_minions:stats admin.upg[23].item
function le_minions:minions/admin/kit/flush
data modify storage le_minions:stats transfer_item set value {id:"minecraft:shulker_box",count:1,components:{"minecraft:custom_data":{le_minions_admin_kit:"loose"}}}
function le_minions:minions/admin/deliver
tellraw @s ["",{text:"[Admin] ",color:"gold"},{text:"All upgrades received.",color:"gray"}]

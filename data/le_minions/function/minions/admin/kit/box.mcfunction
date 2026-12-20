$data modify storage le_minions:stats transfer_item set value {id:"minecraft:$(color)_shulker_box",count:1,components:{"minecraft:item_name":"§6✦ $(name)","minecraft:custom_data":{le_minions_admin_kit:"$(list)"}}}
data modify storage le_minions:stats transfer_item.components."minecraft:container" set from storage le_minions:stats admin_kit.box
function le_minions:minions/admin/deliver

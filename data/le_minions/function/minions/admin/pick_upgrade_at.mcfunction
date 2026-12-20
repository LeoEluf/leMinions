$execute unless data storage le_minions:stats admin.upg[$(i)] run return fail
$data modify storage le_minions:stats transfer_item set from storage le_minions:stats admin.upg[$(i)].item
function le_minions:minions/admin/deliver
tellraw @s ["",{text:"[Admin] ",color:"gold"},{text:"Upgrade received.",color:"gray"}]

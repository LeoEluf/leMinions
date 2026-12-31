# Lowest level still without a choice.
execute unless data entity @s data.leMinions.perks[{src:"lv5"}] run data modify entity @s data.leMinions.offer set value {src:"lv5",lv:5,i:0,opts:[]}
execute unless data entity @s data.leMinions.perks[{src:"lv4"}] run data modify entity @s data.leMinions.offer set value {src:"lv4",lv:4,i:0,opts:[]}
execute unless data entity @s data.leMinions.perks[{src:"lv3"}] run data modify entity @s data.leMinions.offer set value {src:"lv3",lv:3,i:0,opts:[]}
execute unless data entity @s data.leMinions.perks[{src:"lv2"}] run data modify entity @s data.leMinions.offer set value {src:"lv2",lv:2,i:0,opts:[]}
function le_minions:minions/perks/offer/fill

# Actionbar summary of this pulse, for the viewers only.
execute if data entity @s data.leMinions{type:"6"} run return run function le_minions:minions/holo/fish/legend
execute if score #holo_red leMinions.temp matches 1.. if score #holo_yellow leMinions.temp matches 1.. run return run title @a[tag=leMinions.holo_viewer] actionbar [{text:"No soil or support (red): ",color:"red"},{score:{name:"#holo_red",objective:"leMinions.temp"},color:"red"},{text:" | ",color:"gray"},{text:"Blocked (yellow): ",color:"yellow"},{score:{name:"#holo_yellow",objective:"leMinions.temp"},color:"yellow"}]
execute if score #holo_red leMinions.temp matches 1.. run return run title @a[tag=leMinions.holo_viewer] actionbar [{text:"No soil or support (red): ",color:"red"},{score:{name:"#holo_red",objective:"leMinions.temp"},color:"red"}]
execute if score #holo_yellow leMinions.temp matches 1.. run return run title @a[tag=leMinions.holo_viewer] actionbar [{text:"Blocked (yellow): ",color:"yellow"},{score:{name:"#holo_yellow",objective:"leMinions.temp"},color:"yellow"}]
execute if score #holo_unloaded leMinions.temp matches 1.. run return run title @a[tag=leMinions.holo_viewer] actionbar {text:"Part of the area is not loaded",color:"gray"}
title @a[tag=leMinions.holo_viewer] actionbar {text:"Area ready (green)",color:"green"}

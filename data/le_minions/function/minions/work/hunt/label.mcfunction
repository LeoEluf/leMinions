# Name over the mob. Written only when it appears and when its health changes.
$data modify entity @e[tag=leMinions.hunt_named,distance=..7,limit=1] CustomName set value {text:"$(label) ",color:"white",extra:[{text:"❤ $(hp)/$(health)",color:"red"}]}

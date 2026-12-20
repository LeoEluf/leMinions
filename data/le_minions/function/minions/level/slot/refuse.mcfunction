# A real stack in a locked slot: it is not read, so ui/input/flush_input returns it whole.
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/deny
$title @a[tag=this_player,limit=1] actionbar {text:"✖ This slot unlocks at level $(level).",color:"yellow"}

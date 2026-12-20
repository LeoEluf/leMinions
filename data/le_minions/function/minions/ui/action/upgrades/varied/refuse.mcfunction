execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/deny
$title @a[tag=this_player,limit=1] actionbar {text:"$(text)",color:"yellow"}
return fail

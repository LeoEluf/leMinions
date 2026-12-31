# Right click on a button that asks for confirmation; ui/run_click already cleared the question.
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/toggle_off

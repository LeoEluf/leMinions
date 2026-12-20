# First time a player is seen: keep the sound and alert choices the world had before preferences became personal.
tag @s add leMinions.prefs
execute if score .sound leMinions.config matches -1 run tag @s add leMinions.mute_work
execute if score .sound leMinions.config matches -1 run tag @s add leMinions.mobs_off
execute if score .sound leMinions.config matches -1 run tag @s add leMinions.mute_warn
execute if score .events leMinions.config matches -1 run tag @s add leMinions.mute_a_event

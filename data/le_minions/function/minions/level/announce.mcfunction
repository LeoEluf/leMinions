# Floating text above the minion, plus one actionbar line for players right next to it.
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
$execute at @s run function le_minions:minions/display/time {time:"60",text:"§6★ Level $(level)!"}
$execute at @s run title @a[distance=..8] actionbar {text:"★ Minion reached level $(level): choose a bonus in its barrel",color:"gold"}

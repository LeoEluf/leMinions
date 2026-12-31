# Executor: minion marker at its own position; this_player is the validated clicker (ui/on_click).
# Holographic plan: blinks particles over the work area for 160 ticks (8 s). Read-only; clicking again restarts it.
tag @s remove leMinions.warned
scoreboard players operation @a[tag=this_player,limit=1] leMinions.holo_view = @s leMinions.id
scoreboard players set @s leMinions.holo 160
tag @s add leMinions.holo
# The button gains or loses its right click.
tag @s add leMinions.ui_dirty
function le_minions:minions/holo/sound/start
function le_minions:minions/holo/pulse

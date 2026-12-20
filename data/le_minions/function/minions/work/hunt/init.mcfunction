# Executor: mob minion marker, at install and once for minions placed with the one-mob version.
# State: data.leMinions.hunt = {v:2, phase, next, mobs:[{n,x,y,z,yaw,hp}], stuck?}. Entities are only a picture of mobs[].
function le_minions:minions/work/hunt/despawn
data modify entity @s data.leMinions.hunt set value {v:2,phase:"spawn",next:0,mobs:[]}
# Current catalog fields (health, height, sounds...), keeping the base time.
function le_minions:bootstrap/update/changes/stats with entity @s data.leMinions
execute if data entity @s data.leMinions.stats{hostile:1b} run tag @s add leMinions.hostile
tag @s add leMinions.ui_dirty

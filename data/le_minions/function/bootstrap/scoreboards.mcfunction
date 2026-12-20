#Scoreboards
scoreboard objectives add leMinions.config trigger
scoreboard objectives add leMinions.temp dummy
# The admin menu used a trigger objective; removing it also disables the buttons of menus printed before.
scoreboard objectives remove leMinions.admin
scoreboard objectives remove leMinions.menu
scoreboard objectives add leMinions.admin_level dummy
scoreboard objectives add leMinions.id dummy
scoreboard objectives add leMinions.ui_revision dummy
scoreboard objectives add leMinions.time_action dummy
scoreboard objectives add leMinions.round_pct dummy
scoreboard objectives add leMinions.area_hold dummy
scoreboard objectives add leMinions.timer dummy
scoreboard objectives add leMinions.maintenance dummy
scoreboard objectives add leMinions.capacity dummy
scoreboard objectives add leMinions.animation dummy
scoreboard objectives add leMinions.schema_rev dummy
scoreboard objectives add leMinions.reach dummy
# Unused since the mobs have health.
scoreboard objectives remove leMinions.hunt_hits
scoreboard objectives add leMinions.hunt_n dummy
scoreboard objectives add leMinions.peace_seen dummy
scoreboard objectives add leMinions.holo dummy
scoreboard objectives add leMinions.holo_view dummy
scoreboard objectives add leMinions.player_id dummy
scoreboard objectives add leMinions.actor dummy

#Default score values
# Minion levels: total XP for levels 2 to 5, and the base ticks worth 1 XP.
scoreboard players set #xp_2 leMinions.temp 30
scoreboard players set #xp_3 leMinions.temp 100
scoreboard players set #xp_4 leMinions.temp 260
scoreboard players set #xp_5 leMinions.temp 650
scoreboard players set #xp_ticks leMinions.temp 200
# Preparation time waiting for a product is capped at this many base actions (about one full 24-block area).
scoreboard players set #xp_pending_actions leMinions.temp 30
scoreboard players set #64 leMinions.temp 64
scoreboard players set #100 leMinions.temp 100
scoreboard players set #20 leMinions.temp 20
scoreboard players set #10 leMinions.temp 10
scoreboard players set #8 leMinions.temp 8
scoreboard players set #2 leMinions.temp 2
# Rare work events: 1 chance in this number per productive action (0 turns them off).
scoreboard players set #event_chance leMinions.temp 100
scoreboard players set #-1 leMinions.temp -1

# Raise when a release adds a marker migration. Markers whose cached revision differs rerun minions/schema_gate.
scoreboard players set #schema_rev leMinions.temp 15

execute unless score #peace_epoch leMinions.temp matches -2147483648..2147483647 run scoreboard players set #peace_epoch leMinions.temp 0

#Config
execute unless score .events leMinions.config matches -2147483648..2147483647 run scoreboard players set .events leMinions.config 1
execute unless score .sound leMinions.config matches -2147483648..2147483647 run scoreboard players set .sound leMinions.config 1
execute unless score .animation leMinions.config matches -2147483648..2147483647 run scoreboard players set .animation leMinions.config 1
execute unless score .rotation leMinions.config matches -2147483648..2147483647 run scoreboard players set .rotation leMinions.config 1
execute unless score .text_display leMinions.config matches -2147483648..2147483647 run scoreboard players set .text_display leMinions.config 1

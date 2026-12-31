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
# Per player: game time of the last accepted hit on a minion mob (cooldown).
scoreboard objectives add leMinions.hit_last dummy
scoreboard objectives add leMinions.peace_seen dummy
scoreboard objectives add leMinions.holo dummy
scoreboard objectives add leMinions.holo_view dummy
scoreboard objectives add leMinions.player_id dummy
scoreboard objectives add leMinions.actor dummy
scoreboard objectives add leMinions.rate_min dummy
# Moving mode: ticks left and who is choosing the place (minions/move/).
scoreboard objectives add leMinions.move dummy
scoreboard objectives add leMinions.move_by dummy

# Fertilizer upgrade: charges a farming minion holds, and ticks until the next pulse of a minion with the upgrade.
scoreboard objectives add leMinions.fert dummy
scoreboard objectives add leMinions.fert_wait dummy
# Next milestone of the minion, in products (perks/sync).
scoreboard objectives add leMinions.goal dummy
#Default score values
# Minion levels: total XP for levels 2 to 5, and the base ticks worth 1 XP.
scoreboard players set #xp_2 leMinions.temp 50
scoreboard players set #xp_3 leMinions.temp 200
scoreboard players set #xp_4 leMinions.temp 650
scoreboard players set #xp_5 leMinions.temp 2000
scoreboard players set #xp_ticks leMinions.temp 200
# Preparation time waiting for a product is capped at this many base actions (about one full 24-block area).
scoreboard players set #xp_pending_actions leMinions.temp 30
scoreboard players set #64 leMinions.temp 64
scoreboard players set #100 leMinions.temp 100
scoreboard players set #1200 leMinions.temp 1200
scoreboard players set #7200 leMinions.temp 7200
scoreboard players set #20 leMinions.temp 20
scoreboard players set #10 leMinions.temp 10
scoreboard players set #8 leMinions.temp 8
scoreboard players set #2 leMinions.temp 2
scoreboard players set #4 leMinions.temp 4
# Rare work events: 1 chance in this number per productive action (0 turns them off).
scoreboard players set #event_chance leMinions.temp 100
scoreboard players set #-1 leMinions.temp -1
# Most experience points a mob minion can hold (1395 = levels 0 to 30).
scoreboard players set #exp_max leMinions.temp 1395

# Minimum ticks between accepted hits of one player on minion mobs (10 = 0.5 s; 0 turns the cooldown off).
scoreboard players set #hit_cooldown leMinions.temp 10

# Raise when a release adds a marker migration. Markers whose cached revision differs rerun minions/schema_gate.
scoreboard players set #schema_rev leMinions.temp 26

execute unless score #peace_epoch leMinions.temp matches -2147483648..2147483647 run scoreboard players set #peace_epoch leMinions.temp 0

# Edition of the Minion Handbook, and the last one each player was checked for (handbook/notice).
scoreboard objectives add leMinions.book_seen dummy
function le_minions:handbook/rev

#Config
execute unless score .events leMinions.config matches -2147483648..2147483647 run scoreboard players set .events leMinions.config 1
execute unless score .sound leMinions.config matches -2147483648..2147483647 run scoreboard players set .sound leMinions.config 1
execute unless score .animation leMinions.config matches -2147483648..2147483647 run scoreboard players set .animation leMinions.config 1
execute unless score .rotation leMinions.config matches -2147483648..2147483647 run scoreboard players set .rotation leMinions.config 1
# Names above minions: 0 off, 1 type, 2 type and level. On from the start, also in worlds that already have minions.
execute unless score .nametag leMinions.config matches 0..2 run scoreboard players set .nametag leMinions.config 2
execute unless score .text_display leMinions.config matches -2147483648..2147483647 run scoreboard players set .text_display leMinions.config 1

# Panel: personal view state, alert queue, locate and per-marker sync.
scoreboard objectives add leMinions.panel_rev dummy
scoreboard objectives add leMinions.xstate dummy
scoreboard objectives add leMinions.f_state dummy
scoreboard objectives add leMinions.f_fam dummy
scoreboard objectives add leMinions.f_page dummy
scoreboard objectives add leMinions.pend dummy
scoreboard objectives add leMinions.token dummy
scoreboard objectives add leMinions.locate dummy
scoreboard objectives add leMinions.loc_ticks dummy
scoreboard objectives add leMinions.al_full dummy
scoreboard objectives add leMinions.al_blk dummy
scoreboard objectives add leMinions.al_exp dummy
scoreboard objectives add leMinions.al_ev dummy
scoreboard objectives add leMinions.al_next dummy
# Panel: world options and pauses (kept across reloads).
execute unless score .mob_detail leMinions.config matches -2147483648..2147483647 run scoreboard players set .mob_detail leMinions.config 1
execute unless score .mob_dist leMinions.config matches -2147483648..2147483647 run scoreboard players set .mob_dist leMinions.config 1
execute unless score .pause_all leMinions.config matches -2147483648..2147483647 run scoreboard players set .pause_all leMinions.config 0
execute unless score .pause_f1 leMinions.config matches -2147483648..2147483647 run scoreboard players set .pause_f1 leMinions.config 0
execute unless score .pause_f2 leMinions.config matches -2147483648..2147483647 run scoreboard players set .pause_f2 leMinions.config 0
execute unless score .pause_f3 leMinions.config matches -2147483648..2147483647 run scoreboard players set .pause_f3 leMinions.config 0
execute unless score .pause_f4 leMinions.config matches -2147483648..2147483647 run scoreboard players set .pause_f4 leMinions.config 0
execute unless score .pause_f5 leMinions.config matches -2147483648..2147483647 run scoreboard players set .pause_f5 leMinions.config 0
execute unless score .pause_f6 leMinions.config matches -2147483648..2147483647 run scoreboard players set .pause_f6 leMinions.config 0
execute unless score .pause_hostile leMinions.config matches -2147483648..2147483647 run scoreboard players set .pause_hostile leMinions.config 0
execute unless score .export_pause leMinions.config matches -2147483648..2147483647 run scoreboard players set .export_pause leMinions.config 0
execute unless score .has_manager leMinions.config matches -2147483648..2147483647 run scoreboard players set .has_manager leMinions.config 0
execute unless score .panel_rev leMinions.config matches -2147483648..2147483647 run scoreboard players set .panel_rev leMinions.config 1
execute unless score #token leMinions.config matches -2147483648..2147483647 run scoreboard players set #token leMinions.config 0

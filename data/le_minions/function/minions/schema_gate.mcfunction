# Executor: minion marker at its own position. Runs only while leMinions.schema_rev differs from #schema_rev.
# Same checks main_marker used to repeat every tick: schema migration, legacy stock, then the stock guard.
execute unless score @s leMinions.maintenance matches 0..7 run function le_minions:minions/check_player/set_phase
execute unless entity @s[tag=leMinions.removing] unless data entity @s data.leMinions{stats_schema:1,ui_schema:2,content_schema:1,release_schema:1,catalog_schema:3} run function le_minions:minions/schema_gate/migrate
execute unless data entity @s data.leMinions.stock run function le_minions:minions/storage/migrate
execute unless data entity @s data.leMinions.stock run return fail

# A partially migrated marker keeps working, as before, but is not cached.
execute unless data entity @s data.leMinions{stats_schema:1,ui_schema:2,content_schema:1,release_schema:1,catalog_schema:3} run return 1

# Rev 10: minions placed before levels existed become level 4.
execute unless data entity @s data.leMinions.level_schema run function le_minions:minions/level/init
# Rev 11: lower XP thresholds. up runs only when the level rises, so /reload does not repeat it.
function le_minions:minions/level/recompute

# Rev 20: smaller storage (catalog_3), higher XP thresholds (level/floor) and the menu with the new clicks. Rev 21: new button positions.
# Rev 22: the head has a single page and is the on/off button.
data remove entity @s data.leMinions.ui.help
# Rev 23: Appearance gained the name option. Rev 24: Move Minion on slot 12.

# Bonuses follow the current catalog values.
execute if data entity @s data.leMinions.perks run function le_minions:minions/perks/apply
# Rev 25: level choices. Levels already reached are waiting; nothing is chosen for the player.
function le_minions:minions/perks/sync
# Rev 26: milestones (perks/sync) and the tags of the Fertilizer upgrade.
function le_minions:minions/work/fert/sync

# Mirror rarely changing flags into tags so the tick reads no marker NBT for them.
tag @s remove leMinions.export
execute if data entity @s data.leMinions{export_stock:1b} run tag @s add leMinions.export
tag @s remove leMinions.power_off
execute if data entity @s data.leMinions{power_off:1b} run tag @s add leMinions.power_off
execute if entity @s[tag=leMinions.bulk_off] run tag @s add leMinions.power_off
tag @s remove leMinions.ui_ambiguous
execute if data entity @s data.leMinions.ui.input_ambiguous run tag @s add leMinions.ui_ambiguous
# Rev 9: upgrades installed before the visual redesign get the new name and lore.
function le_minions:minions/upgrades/item/refresh {slot:"19"}
function le_minions:minions/upgrades/item/refresh {slot:"20"}
execute if function le_minions:minions/upgrades/effects/more_mobs/active run function le_minions:minions/work/area/retime
# Rebuild the menu once per schema revision, so new buttons (new layout, rev 12, 21 and 22) reach menus built earlier.
tag @s add leMinions.ui_dirty
execute unless data entity @s data.leMinions.ui{page:"root"} positioned ~ ~-1 ~ run function le_minions:minions/check_player/is_far

# Rev 4: bring back an armor stand displaced by the tree-wait bug (minions/recover_stand).
function le_minions:minions/recover_stand
# Rev 13: mob minions keep a list of mobs.
execute if entity @s[tag=leMinions.hunter] unless data entity @s data.leMinions.hunt{v:2} at @s run function le_minions:minions/work/hunt/init
# Rev 14: mob drops come from the vanilla tables; refresh the catalog copy and redraw the entities (mobs[] is kept).
execute if entity @s[tag=leMinions.hunter] at @s run function le_minions:minions/work/hunt/refresh
# Rev 15: the Snow minion got its own head; only the texture changes.
execute if data entity @s data.leMinions{type:"1",material:"snow"} run function le_minions:minions/head_refresh
# Rev 18: work sounds copied into the marker gain the personal mute filter.
execute unless entity @s[tag=leMinions.hunter] run function le_minions:panel/migrate_sounds with entity @s data.leMinions
# Rev 19: the hourly rate starts measuring; the total starts at zero.
function le_minions:minions/stats/rate_start
tag @s remove leMinions.migration_pending
scoreboard players operation @s leMinions.schema_rev = #schema_rev leMinions.temp
return 1

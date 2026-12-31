# Balance of 2026-12-30: smaller storage. Runs once per marker, after catalog_2 (also for newly placed minions).
# Installed storage upgrades take the new catalog values and max_storage is recomputed. Stock is never touched: a minion
# above its new capacity only pauses (storage full) until items are collected. The schema is written last.
function le_minions:bootstrap/update/changes/catalog_2/upgrade {slot:"1",kind:"storage"}
function le_minions:bootstrap/update/changes/catalog_2/upgrade {slot:"2",kind:"storage"}
function le_minions:minions/level/capacity
data modify entity @s data.leMinions.catalog_schema set value 3
tag @s add leMinions.ui_dirty
return 1

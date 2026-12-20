# A real stack over an installed upgrade: validate the new one before giving the old one back.
$function le_minions:minions/ui/action/upgrades/varied/read {slot:"$(slot)",other:"$(other)",pos:"$(pos)"}
$execute if function le_minions:minions/ui/action/upgrades/varied/is_same_$(slot) run return run function le_minions:minions/ui/action/upgrades/same_feedback
execute unless function le_minions:minions/ui/action/upgrades/varied/validate run return fail
scoreboard players set #delivery_result leMinions.temp 0
$execute store result score #delivery_result leMinions.temp run function le_minions:minions/ui/action/upgrades/return_upgrade {slot:"$(slot)"}
execute unless score #delivery_result leMinions.temp matches 1.. run return fail
$data remove entity @s data.leMinions.ui.upgrades.$(slot)
return run function le_minions:minions/ui/action/upgrades/varied/commit with storage le_minions:stats varied

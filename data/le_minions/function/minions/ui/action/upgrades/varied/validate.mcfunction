# Returns 1 when the stack in storage varied may be installed; otherwise tells the player and fails.
# A refused stack stays in the input queue, so ui/input/flush_input returns it whole.
execute unless data storage le_minions:stats varied.stack.components."minecraft:custom_data".le_minions_upgrade{schema:1} run return run function le_minions:minions/ui/action/upgrades/varied/refuse {text:"✖ Not a minion upgrade."}
execute unless function le_minions:minions/upgrades/item/lookup run return run function le_minions:minions/ui/action/upgrades/varied/refuse {text:"✖ Unknown upgrade."}
scoreboard players set #varied_ok leMinions.temp 0
function le_minions:minions/ui/action/upgrades/varied/eligible with entity @s data.leMinions
execute if score #varied_ok leMinions.temp matches 0 if data storage le_minions:stats varied.def.refusal run return run function le_minions:minions/ui/action/upgrades/varied/refuse with storage le_minions:stats varied.def.refusal
execute if score #varied_ok leMinions.temp matches 0 run return run function le_minions:minions/ui/action/upgrades/varied/refuse {text:"✖ This minion cannot use it."}
scoreboard players set #varied_conflict leMinions.temp 0
function le_minions:minions/ui/action/upgrades/varied/conflict_check with storage le_minions:stats varied
execute if score #varied_conflict leMinions.temp matches 1 run return run function le_minions:minions/ui/action/upgrades/varied/refuse {text:"✖ Already installed or incompatible."}
return 1

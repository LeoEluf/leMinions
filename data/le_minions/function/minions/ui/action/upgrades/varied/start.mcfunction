# A real stack in an empty varied slot.
$function le_minions:minions/ui/action/upgrades/varied/read {slot:"$(slot)",other:"$(other)",pos:"$(pos)"}
execute unless function le_minions:minions/ui/action/upgrades/varied/validate run return fail
return run function le_minions:minions/ui/action/upgrades/varied/commit with storage le_minions:stats varied

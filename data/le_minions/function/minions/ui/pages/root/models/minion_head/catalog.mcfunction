# Arguments: data.leMinions (type, material). Menu texts come from the current catalog, so placed minions get them too.
$data modify storage le_minions:ui head.layout set from storage le_minions:stats $(type).layout
$execute if data storage le_minions:stats $(type).$(material).layout run data modify storage le_minions:ui head.layout set from storage le_minions:stats $(type).$(material).layout

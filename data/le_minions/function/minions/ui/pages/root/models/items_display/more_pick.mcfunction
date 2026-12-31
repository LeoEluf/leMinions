# Argument: sel. A choice that is no longer hidden or stored falls back to the first type.
$execute if data storage le_minions:ui stock_display.entries[{id:"$(sel)"}] run data modify storage le_minions:ui more.id set value "$(sel)"

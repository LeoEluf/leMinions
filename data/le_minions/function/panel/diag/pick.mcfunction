# Loads the entry of id $(id) into row (empty when it is no longer registered).
data remove storage le_minions:panel row
$data modify storage le_minions:panel row set from storage le_minions:registry list[{id:$(id)}]

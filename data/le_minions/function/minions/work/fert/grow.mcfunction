# Arguments: x, y, z, soil, block. The plant is checked again; returns 1 when the charge was used.
$execute positioned ~$(x) ~$(y) ~$(z) if block ~ ~-1 ~ $(soil) if block ~ ~ ~ $(block) run return run function le_minions:minions/work/fert/age {block:"$(block)"}
return 0

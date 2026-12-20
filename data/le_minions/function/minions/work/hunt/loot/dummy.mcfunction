# Arguments: mob, extra (from stats).
$summon $(mob) ~ ~ ~ {NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,CanPickUpLoot:0b,Tags:["leMinions.loot_dummy"]}
$data merge entity @e[type=$(mob),tag=leMinions.loot_dummy,distance=..1,limit=1] $(extra)

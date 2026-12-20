# Executor: minion marker, after the loot fits (hunt/kill) and in the Pantry candidate list. Raw meat only:
# meat that already came out cooked (fire) has another id and is left alone. Arguments live in le_minions:stats.
execute if data storage le_minions:stats loot_all[{id:"minecraft:beef"}] run data modify storage le_minions:stats loot_all[{id:"minecraft:beef"}].id set value "minecraft:cooked_beef"
execute if data storage le_minions:stats loot_all[{id:"minecraft:mutton"}] run data modify storage le_minions:stats loot_all[{id:"minecraft:mutton"}].id set value "minecraft:cooked_mutton"
execute if data storage le_minions:stats loot_all[{id:"minecraft:porkchop"}] run data modify storage le_minions:stats loot_all[{id:"minecraft:porkchop"}].id set value "minecraft:cooked_porkchop"
execute if data storage le_minions:stats loot_all[{id:"minecraft:chicken"}] run data modify storage le_minions:stats loot_all[{id:"minecraft:chicken"}].id set value "minecraft:cooked_chicken"
execute if data storage le_minions:stats loot_all[{id:"minecraft:rabbit"}] run data modify storage le_minions:stats loot_all[{id:"minecraft:rabbit"}].id set value "minecraft:cooked_rabbit"
execute if data storage le_minions:stats loot_event{item:"beef"} run data modify storage le_minions:stats loot_event.item set value "cooked_beef"
execute if data storage le_minions:stats loot_event{item:"mutton"} run data modify storage le_minions:stats loot_event.item set value "cooked_mutton"
execute if data storage le_minions:stats loot_event{item:"porkchop"} run data modify storage le_minions:stats loot_event.item set value "cooked_porkchop"
execute if data storage le_minions:stats loot_event{item:"chicken"} run data modify storage le_minions:stats loot_event.item set value "cooked_chicken"
execute if data storage le_minions:stats loot_event{item:"rabbit"} run data modify storage le_minions:stats loot_event.item set value "cooked_rabbit"

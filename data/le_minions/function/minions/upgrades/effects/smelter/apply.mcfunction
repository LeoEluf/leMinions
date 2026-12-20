# Replaces the id of the product about to be credited (storage reward.id). One vanilla furnace recipe each, 1 to 1.
# Only the new production is smelted: the stock already held is never converted (it cannot be undone).
execute if data storage le_minions:stats reward{id:"raw_iron"} run return run data modify storage le_minions:stats reward.id set value "iron_ingot"
execute if data storage le_minions:stats reward{id:"raw_gold"} run return run data modify storage le_minions:stats reward.id set value "gold_ingot"
execute if data storage le_minions:stats reward{id:"raw_copper"} run return run data modify storage le_minions:stats reward.id set value "copper_ingot"
execute if data storage le_minions:stats reward{id:"cobblestone"} run return run data modify storage le_minions:stats reward.id set value "stone"
execute if data storage le_minions:stats reward{id:"ancient_debris"} run return run data modify storage le_minions:stats reward.id set value "netherite_scrap"

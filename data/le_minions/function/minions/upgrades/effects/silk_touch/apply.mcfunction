# The product becomes the mined block itself (vanilla silk touch loot): 1 per action.
# Only new production changes; the stock already held stays as it is.
data modify storage le_minions:stats silk set value {}
data modify storage le_minions:stats silk.from set from storage le_minions:stats reward.id
execute if data storage le_minions:stats silk{from:"coal"} run data modify storage le_minions:stats silk.to set value "coal_ore"
execute if data storage le_minions:stats silk{from:"raw_iron"} run data modify storage le_minions:stats silk.to set value "iron_ore"
execute if data storage le_minions:stats silk{from:"raw_copper"} run data modify storage le_minions:stats silk.to set value "copper_ore"
execute if data storage le_minions:stats silk{from:"redstone"} run data modify storage le_minions:stats silk.to set value "redstone_ore"
execute if data storage le_minions:stats silk{from:"lapis_lazuli"} run data modify storage le_minions:stats silk.to set value "lapis_ore"
execute if data storage le_minions:stats silk{from:"raw_gold"} run data modify storage le_minions:stats silk.to set value "gold_ore"
execute if data storage le_minions:stats silk{from:"diamond"} run data modify storage le_minions:stats silk.to set value "diamond_ore"
execute if data storage le_minions:stats silk{from:"quartz"} run data modify storage le_minions:stats silk.to set value "nether_quartz_ore"
execute if data storage le_minions:stats silk{from:"emerald"} run data modify storage le_minions:stats silk.to set value "emerald_ore"
execute if data storage le_minions:stats silk{from:"glowstone_dust"} run data modify storage le_minions:stats silk.to set value "glowstone"
execute if data storage le_minions:stats silk{from:"clay_ball"} run data modify storage le_minions:stats silk.to set value "clay"
execute if data storage le_minions:stats silk{from:"amethyst_shard"} run data modify storage le_minions:stats silk.to set value "small_amethyst_bud"
execute unless data storage le_minions:stats silk.to run return 0
data modify storage le_minions:stats reward.id set from storage le_minions:stats silk.to
data modify storage le_minions:stats reward.max set value 1
scoreboard players set #roll_max leMinions.temp 1

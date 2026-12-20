# Work routine of placing/breaking minions (types 1 and 2), see minions/work/phase/.
# fill_pct: occupancy of the usable cells that ends preparation. drain_pct: occupancy that ends harvesting.
# batch_time_pct: cost, in normal intervals, of a harvest round that broke two blocks.
data modify storage le_minions:stats routine set value {fill_pct:60,drain_pct:30,batch_time_pct:150}

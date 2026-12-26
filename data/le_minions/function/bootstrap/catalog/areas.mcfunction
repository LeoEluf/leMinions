# Work area of the grid minions (types 1 to 3). Radius r covers offsets -r..r on X and Z: side 2r+1, always odd.
# base_radius: no upgrade. max_radius: safety limit (11 x 11 = 120 cells per scan).
# min_ticks: floor (in tenths of a tick) that the area time bonus never goes below.
# by_id: varied upgrades with category "area". time_pct multiplies the time between actions.
# mob_extra / mob_extra_time_pct: More Mobs upgrade (extra mobs; multiplies the action time, after the area).
# mob_limit: mobs alive at once (mob minions); mob_time_pct replaces time_pct for them.
# fish_time_pct: the same for the fishing minion.
data modify storage le_minions:stats areas set value {base_radius:2,max_radius:5,min_ticks:200,mob_limit:3,mob_extra:2,mob_extra_time_pct:85,by_id:{area_7x7:{radius:3,time_pct:95,mob_time_pct:80,fish_time_pct:80,mob_limit:5}}}

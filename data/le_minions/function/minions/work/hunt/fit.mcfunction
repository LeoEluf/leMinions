# Positioned where the feet would be. Returns 1 when the mob fits: free blocks up to its height, ground below.
execute unless block ~ ~ ~ #le_minions:mob_space run return fail
execute if score #hunt_h leMinions.temp matches 2.. unless block ~ ~1 ~ #le_minions:mob_space run return fail
execute if score #hunt_h leMinions.temp matches 3.. unless block ~ ~2 ~ #le_minions:mob_space run return fail
execute if block ~ ~-1 ~ #le_minions:mob_no_floor run return fail
execute if score #hunt_wide leMinions.temp matches 1 unless block ~1 ~ ~ #le_minions:mob_space run return fail
execute if score #hunt_wide leMinions.temp matches 1 unless block ~-1 ~ ~ #le_minions:mob_space run return fail
execute if score #hunt_wide leMinions.temp matches 1 unless block ~ ~ ~1 #le_minions:mob_space run return fail
execute if score #hunt_wide leMinions.temp matches 1 unless block ~ ~ ~-1 #le_minions:mob_space run return fail
return 1

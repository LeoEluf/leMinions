# Positioned at one cell. Water that can be fished: source blocks, also with plants or bubbles in them.
execute if block ~ ~ ~ minecraft:water[level=0] run return 1
execute if block ~ ~ ~ #le_minions:fishing_water run return 1
return fail

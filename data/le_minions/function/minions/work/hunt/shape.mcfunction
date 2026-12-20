# Executor: minion marker. Space the mob needs: #hunt_h blocks high, #hunt_wide = 1 also needs the four neighbors.
execute store result score #hunt_h leMinions.temp run data get entity @s data.leMinions.stats.height
execute store result score #hunt_wide leMinions.temp run data get entity @s data.leMinions.stats.wide

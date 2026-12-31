# Once per second: players who never received the Minion Handbook. The advancement progress/handbook is the record of the
# delivery: it is saved with the player, so /reload, death and rejoining never give another copy.
# @e and not @a: dead players are left for later, because their inventory is lost on respawn.
scoreboard players set #book_wait leMinions.temp 20
execute as @e[type=player,gamemode=!spectator,advancements={le_minions:progress/handbook=false}] at @s run function le_minions:handbook/deliver
execute as @a unless score @s leMinions.book_seen = #book_rev leMinions.temp run function le_minions:handbook/notice

execute unless score #transfer_ready leMinions.temp matches 1 run return 0

execute as @e[tag=leMinions.minion_setup,tag=!leMinions.minion,type=marker] at @s run function le_minions:minions/new/start

# Rotate background barrel reads across eight ticks.
execute store result score #maintenance leMinions.temp run time query gametime
scoreboard players operation #minute leMinions.temp = #maintenance leMinions.temp
scoreboard players operation #minute leMinions.temp /= #1200 leMinions.temp
scoreboard players operation #maintenance leMinions.temp %= #8 leMinions.temp

# Each player marks the minions inside its own block interaction range (player/reach/).
execute as @a at @s anchored eyes positioned ^ ^ ^ run function le_minions:player/reach/scan

# Difficulty, for hostile mob minions. #peace_epoch counts the Peaceful periods seen.
execute store result score #difficulty leMinions.temp run difficulty
execute if score #difficulty leMinions.temp matches 0 unless score #was_peaceful leMinions.temp matches 1 run scoreboard players add #peace_epoch leMinions.temp 1
scoreboard players set #was_peaceful leMinions.temp 0
execute if score #difficulty leMinions.temp matches 0 run scoreboard players set #was_peaceful leMinions.temp 1

#minion marker
execute as @e[tag=leMinions.minion,type=marker] at @s run function le_minions:minions/main_marker

#holographic plan
execute as @e[tag=leMinions.holo,type=marker] at @s run function le_minions:minions/holo/loop

#moving mode
execute as @e[tag=leMinions.moving,type=marker] at @s run function le_minions:minions/move/loop

#display
execute as @e[tag=leMinions.minion_display,type=text_display,scores={leMinions.timer=1..}] run function le_minions:minions/display/loop

# Personal preferences of new players, and queued actionbar alerts.
execute as @a[tag=!leMinions.prefs] run function le_minions:panel/prefs_init
execute if score #al_pending leMinions.temp matches 1.. run function le_minions:panel/alerts/flush

# Minion Handbook of players who never received it.
execute unless score #book_wait leMinions.temp matches 1.. run function le_minions:handbook/check
scoreboard players remove #book_wait leMinions.temp 1

#config
execute as @a[scores={leMinions.config=1..},tag=!leMinions.panel_req] run function le_minions:panel/request


#miscellaneous
# Component test instead of nbt=: same match, without serializing every item entity.
execute as @e[type=item] if items entity @s contents *[minecraft:custom_data~{leMinions:{}}] run kill @s
clear @a *[custom_data~{leMinions:{}}]
scoreboard players enable @a leMinions.config

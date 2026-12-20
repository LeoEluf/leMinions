# Interface sound, always on. Run as and at the player: /trigger leMinions.config page.
execute if entity @s[tag=leMinions.mute_ui] run return 0
playsound minecraft:item.book.page_turn master @s ~ ~ ~ 0.9 1.1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.4 1.4

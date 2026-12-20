tellraw @s ""
tellraw @s ["",{"text":"LeMinions","color":"#9FE2BF","bold":true},{"text":"  |  ","color":"dark_gray"},{"text":"Links","color":"white","bold":true}]
tellraw @s ""
tellraw @s ["",{"text":"Download","color":"#CCCCFF","bold":true,"hover_event":{"action":"show_text","value":"Official project pages"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"CurseForge","color":"aqua","underlined":true,"click_event":{"action":"open_url","url":"https://www.curseforge.com/minecraft/data-packs/leminions"},"hover_event":{"action":"show_text","value":"Open the CurseForge page\n§7www.curseforge.com/minecraft/data-packs/leminions"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Modrinth","color":"aqua","underlined":true,"click_event":{"action":"open_url","url":"https://modrinth.com/project/5Ssk6Kim"},"hover_event":{"action":"show_text","value":"Open the Modrinth page\n§7modrinth.com/project/5Ssk6Kim"}}]
tellraw @s ""
tellraw @s ["",{"text":"Source","color":"#CCCCFF","bold":true,"hover_event":{"action":"show_text","value":"Code and bug reports"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"GitHub","color":"aqua","underlined":true,"click_event":{"action":"open_url","url":"https://github.com/LeoEluf/leMinions"},"hover_event":{"action":"show_text","value":"Open the source code on GitHub\n§7github.com/LeoEluf/leMinions"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Report an issue","color":"aqua","underlined":true,"click_event":{"action":"open_url","url":"https://github.com/LeoEluf/leMinions/issues"},"hover_event":{"action":"show_text","value":"Report a bug or suggest a feature on GitHub\n§7github.com/LeoEluf/leMinions/issues"}}]
tellraw @s ""
tellraw @s ["",{"text":"Older pages","color":"#CCCCFF","bold":true,"hover_event":{"action":"show_text","value":"Still online; downloads are on the pages above"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Planet Minecraft","color":"aqua","underlined":true,"click_event":{"action":"open_url","url":"https://www.planetminecraft.com/data-pack/leminion-v1-0-mc-1-21-3/"},"hover_event":{"action":"show_text","value":"The original Planet Minecraft page\n§7www.planetminecraft.com/data-pack/leminion-v1-0-mc-1-21-3/"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Showcase video","color":"aqua","underlined":true,"click_event":{"action":"open_url","url":"https://youtu.be/j01QNZviIbw"},"hover_event":{"action":"show_text","value":"Watch the YouTube showcase\n§7youtu.be/j01QNZviIbw"}}]
tellraw @s ""
tellraw @s ["",{"text":"⌂","color":"#FF7F50","bold":true,"hover_event":{"action":"show_text","value":"Home: the main menu"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 1"}}]
function le_minions:sound/menu_page

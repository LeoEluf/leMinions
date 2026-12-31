# Executor: the player who used /trigger leMinions.config. Every button sets one explicit value:
# 1-14 pages · 15 another Minion Handbook · 16 update the one carried · 100-104 buttons of old menus · 110-159 settings · 400-426 bulk (asks first) · 500-699 diagnostics filters
# and page · 200000+id details · 300000+id locate · 1000000+token confirm a bulk action.
scoreboard players operation #v leMinions.temp = @s leMinions.config
execute if score #v leMinions.temp matches ..104 run return run function le_minions:panel/nav
execute if score #v leMinions.temp matches 110..159 run return run function le_minions:panel/setting
execute if score #v leMinions.temp matches 400..426 run return run function le_minions:panel/bulk/ask
execute if score #v leMinions.temp matches 500..699 run return run function le_minions:panel/diag/input
execute if score #v leMinions.temp matches 1000000.. run return run function le_minions:panel/bulk/confirm
execute if score #v leMinions.temp matches 300000..999999 run return run function le_minions:panel/diag/locate
execute if score #v leMinions.temp matches 200000..299999 run return run function le_minions:panel/diag/details
function le_minions:panel/page/home

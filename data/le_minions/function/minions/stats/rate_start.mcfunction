# Executor: minion marker, at install and once for minions placed before 1.7. Starts measuring now, with no invented history.
execute if data entity @s data.leMinions.rate.from run return 0
data modify entity @s data.leMinions.rate set value {from:0,b:[]}
execute store result entity @s data.leMinions.rate.from int 1 run time query gametime

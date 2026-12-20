# Emptied first: killing a container that still has items would drop them.
data modify entity @s Items set value []
kill @s

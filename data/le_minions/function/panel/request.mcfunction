# The panel runs one tick later, in its own command chain (long lists never cut the minions' tick short).
tag @s add leMinions.panel_req
schedule function le_minions:panel/run 1t append

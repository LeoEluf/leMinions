data remove entity @s data.leMinions.offer.opts[{id:"fast_learner"}]
data modify entity @s data.leMinions.offer.i set value 0
data remove entity @s data.leMinions.ui.confirm
tag @s remove leMinions.confirming
function le_minions:minions/perks/offer/fill

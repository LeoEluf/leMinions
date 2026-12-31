# Executor: minion marker with a pending choice. Leaves a valid offer in data.leMinions.offer = {src,lv,i,opts:[{id}]}.
# Drawn once per level and kept until answered: closing the menu, /reload or the egg do not draw again.
execute if data entity @s data.leMinions.offer run function le_minions:minions/perks/offer/answered with entity @s data.leMinions.offer
execute unless data entity @s data.leMinions.offer.opts[0] run function le_minions:minions/perks/offer/new
# Level XP is worth nothing at the last level: that option is replaced.
execute if data entity @s data.leMinions{level:5} if data entity @s data.leMinions.offer.opts[{id:"fast_learner"}] run function le_minions:minions/perks/offer/swap

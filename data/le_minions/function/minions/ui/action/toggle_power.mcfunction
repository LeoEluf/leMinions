# Executor: minion marker at its own position (the button cmd adds positioned ~ ~1 ~ to the barrel context of ui/on_click);
# animation/reset teleports the armor stand to ~ ~ ~, so this must not run at the barrel. this_player is the validated clicker.
# Minion head, slot 4. The state is data.leMinions.power_off:1b (absent = on) with the mirror tag leMinions.power_off.
execute if data entity @s data.leMinions{power_off:1b} run return run function le_minions:minions/ui/action/power/on
return run function le_minions:minions/ui/action/power/off

# Positioned at one cell, at the marker level (~ ~ ~, the barrel is at ~ ~-1 ~). Only that level or one below.
execute if function le_minions:minions/work/hunt/fit run return run function le_minions:minions/work/hunt/add {y:0}
execute positioned ~ ~-1 ~ if function le_minions:minions/work/hunt/fit run function le_minions:minions/work/hunt/add {y:-1}

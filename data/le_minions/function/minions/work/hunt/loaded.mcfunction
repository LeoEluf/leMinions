# Returns 1 when the whole area (radius 3 plus one neighbor) is loaded. An unseen block or mob must not be judged.
execute unless loaded ~4 ~ ~4 run return fail
execute unless loaded ~-4 ~ ~4 run return fail
execute unless loaded ~4 ~ ~-4 run return fail
execute unless loaded ~-4 ~ ~-4 run return fail
return 1

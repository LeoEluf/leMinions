# Arguments: id and take of the first hidden type.
data modify storage le_minions:ui mask[{Slot:17b}].components."minecraft:lore" append value " "
$data modify storage le_minions:ui mask[{Slot:17b}].components."minecraft:lore" append value [{text:"▶ ",color:"yellow",italic:false},{text:"Click: take next ($(take))",color:"gray"}]

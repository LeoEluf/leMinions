# Diamond milestone: the name written by the level block gains a frame.
data modify storage le_minions:ui frame set value {}
data modify storage le_minions:ui frame.name set from storage le_minions:ui head_item.components.item_name
function le_minions:minions/ui/pages/root/models/minion_head/frame_name with storage le_minions:ui frame
data remove storage le_minions:ui frame

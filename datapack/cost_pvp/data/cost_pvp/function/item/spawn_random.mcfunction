# Spawn one enabled cost item at a weighted-random point (center points are duplicated).
scoreboard players set #item_count cp_state 0
execute as @e[type=minecraft:item,tag=cp_cost_item] run scoreboard players add #item_count cp_state 1
execute if score #item_count cp_state >= #item_max_on_field cp_state run return 0
scoreboard players set #item_attempts cp_state 0
function cost_pvp:item/spawn_try

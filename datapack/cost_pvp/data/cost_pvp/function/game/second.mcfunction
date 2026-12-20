scoreboard players set #tick_counter cp_state 0
scoreboard players remove #time_left_sec cp_state 1
scoreboard players remove #item_spawn_countdown cp_state 1
execute if score #item_spawn_countdown cp_state matches ..0 run scoreboard players operation #item_spawn_countdown cp_state = #item_spawn_interval_sec cp_state
execute if score #item_spawn_countdown cp_state = #item_spawn_interval_sec cp_state in cost_pvp:arena run function cost_pvp:item/spawn_random
execute store result bossbar cost_pvp:time value run scoreboard players get #time_left_sec cp_state
bossbar set cost_pvp:time players @a[tag=cp_participant]
function cost_pvp:game/update_bossbar_name
function cost_pvp:game/update_sidebar
execute if score #time_left_sec cp_state matches ..0 if score #red_kills cp_state > #blue_kills cp_state run function cost_pvp:game/end_red
execute if score #phase cp_state matches 1 if score #time_left_sec cp_state matches ..0 if score #blue_kills cp_state > #red_kills cp_state run function cost_pvp:game/end_blue
execute if score #phase cp_state matches 1 if score #time_left_sec cp_state matches ..0 if score #red_kills cp_state = #blue_kills cp_state run function cost_pvp:game/end_draw

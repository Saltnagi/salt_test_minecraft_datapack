scoreboard players operation #time_min cp_state = #time_left_sec cp_state
scoreboard players operation #time_min cp_state /= #const_60 cp_state
scoreboard players operation #time_sec cp_state = #time_left_sec cp_state
scoreboard players operation #time_sec cp_state %= #const_60 cp_state
execute store result storage cost_pvp:temp min int 1 run scoreboard players get #time_min cp_state
execute store result storage cost_pvp:temp sec int 1 run scoreboard players get #time_sec cp_state
function cost_pvp:game/bossbar_name_macro with storage cost_pvp:temp

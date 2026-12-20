execute if score #phase cp_state matches 1 if score #red_kills cp_state >= #target_kills cp_state run function cost_pvp:game/end_red
execute if score #phase cp_state matches 1 if score #blue_kills cp_state >= #target_kills cp_state run function cost_pvp:game/end_blue

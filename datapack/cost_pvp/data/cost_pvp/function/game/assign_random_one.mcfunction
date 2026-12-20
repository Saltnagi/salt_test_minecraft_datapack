execute store result score #assign_roll cp_state run random value 1..2
execute if score #red_count cp_state < #blue_count cp_state run function cost_pvp:game/assign_red
execute if score #blue_count cp_state < #red_count cp_state run function cost_pvp:game/assign_blue
execute if score #red_count cp_state = #blue_count cp_state if score #assign_roll cp_state matches 1 run function cost_pvp:game/assign_red
execute if score #red_count cp_state = #blue_count cp_state if score #assign_roll cp_state matches 2 run function cost_pvp:game/assign_blue

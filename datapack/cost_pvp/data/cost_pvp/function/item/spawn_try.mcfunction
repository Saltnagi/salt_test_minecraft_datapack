scoreboard players add #item_attempts cp_state 1
execute store result score #item_roll cp_state run random value 1..8
scoreboard players set #item_roll_enabled cp_state 0
execute if score #item_roll cp_state matches 1 if score #item_power_heart cp_state matches 1.. run scoreboard players set #item_roll_enabled cp_state 1
execute if score #item_roll cp_state matches 2 if score #item_swift_feather cp_state matches 1.. run scoreboard players set #item_roll_enabled cp_state 1
execute if score #item_roll cp_state matches 3 if score #item_leap_foot cp_state matches 1.. run scoreboard players set #item_roll_enabled cp_state 1
execute if score #item_roll cp_state matches 4 if score #item_archer_string cp_state matches 1.. run scoreboard players set #item_roll_enabled cp_state 1
execute if score #item_roll cp_state matches 5 if score #item_ruin_sword cp_state matches 1.. run scoreboard players set #item_roll_enabled cp_state 1
execute if score #item_roll cp_state matches 6 if score #item_healing_water cp_state matches 1.. run scoreboard players set #item_roll_enabled cp_state 1
execute if score #item_roll cp_state matches 7 if score #item_iron_pill cp_state matches 1.. run scoreboard players set #item_roll_enabled cp_state 1
execute if score #item_roll cp_state matches 8 if score #item_veil cp_state matches 1.. run scoreboard players set #item_roll_enabled cp_state 1
execute if score #item_roll_enabled cp_state matches 0 if score #item_attempts cp_state matches ..20 run function cost_pvp:item/spawn_try
execute if score #item_roll_enabled cp_state matches 0 run return 0
execute store result score #item_point cp_state run random value 1..14
execute if score #item_point cp_state matches 1 run function cost_pvp:item/spawn_at_1
execute if score #item_point cp_state matches 2 run function cost_pvp:item/spawn_at_2
execute if score #item_point cp_state matches 3 run function cost_pvp:item/spawn_at_3
execute if score #item_point cp_state matches 4 run function cost_pvp:item/spawn_at_4
execute if score #item_point cp_state matches 5 run function cost_pvp:item/spawn_at_5
execute if score #item_point cp_state matches 6 run function cost_pvp:item/spawn_at_6
execute if score #item_point cp_state matches 7 run function cost_pvp:item/spawn_at_7
execute if score #item_point cp_state matches 8 run function cost_pvp:item/spawn_at_8
execute if score #item_point cp_state matches 9 run function cost_pvp:item/spawn_at_9
execute if score #item_point cp_state matches 10 run function cost_pvp:item/spawn_at_10
execute if score #item_point cp_state matches 11 run function cost_pvp:item/spawn_at_11
execute if score #item_point cp_state matches 12 run function cost_pvp:item/spawn_at_12
execute if score #item_point cp_state matches 13 run function cost_pvp:item/spawn_at_13
execute if score #item_point cp_state matches 14 run function cost_pvp:item/spawn_at_14

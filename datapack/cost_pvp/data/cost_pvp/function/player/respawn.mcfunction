scoreboard players set @s cp_respawn_pending -1
execute if score @s cp_team matches 1 run function cost_pvp:player/prepare_red
execute if score @s cp_team matches 2 run function cost_pvp:player/prepare_blue

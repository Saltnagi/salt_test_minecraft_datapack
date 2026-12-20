scoreboard players operation @s cp_tmp = @s cp_deaths_raw
scoreboard players operation @s cp_tmp -= @s cp_last_deaths
scoreboard players operation @s cp_deaths += @s cp_tmp
execute store result score @s cp_last_deaths run scoreboard players get @s cp_deaths_raw
scoreboard players set @s cp_streak 0
function cost_pvp:player/clear_cost_effects
scoreboard players set @s cp_respawn_pending 2

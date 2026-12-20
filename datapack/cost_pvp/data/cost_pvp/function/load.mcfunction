# cost_pvp load - Minecraft Java Edition 26.3 (data pack format 121.0)
scoreboard objectives add cp_state dummy
scoreboard objectives add cp_sidebar dummy {text:"cost_pvp",color:"gold",bold:true}
scoreboard objectives add cp_kills_raw playerKillCount
scoreboard objectives add cp_deaths_raw deathCount
scoreboard objectives add cp_kills dummy
scoreboard objectives add cp_deaths dummy
scoreboard objectives add cp_last_kills dummy
scoreboard objectives add cp_last_deaths dummy
scoreboard objectives add cp_streak dummy
scoreboard objectives add cp_team dummy
scoreboard objectives add cp_team_pref dummy
scoreboard objectives add cp_tmp dummy
scoreboard objectives add cp_respawn_pending dummy
scoreboard objectives add cp_join trigger
scoreboard objectives add cp_red trigger
scoreboard objectives add cp_blue trigger
scoreboard objectives add cp_leave trigger
scoreboard objectives add cp_start trigger
scoreboard objectives add cp_menu trigger
team add cp_red {text:"赤チーム",color:"red"}
team add cp_blue {text:"青チーム",color:"blue"}
team modify cp_red color red
team modify cp_blue color blue
team modify cp_red friendlyFire false
team modify cp_blue friendlyFire false
team modify cp_red nametagVisibility always
team modify cp_blue nametagVisibility always
bossbar add cost_pvp:time {text:"残り時間",color:"white"}
bossbar set cost_pvp:time color yellow
bossbar set cost_pvp:time style progress
execute unless score #phase cp_state matches 0.. run scoreboard players set #phase cp_state 0
execute unless score #target_kills cp_state matches 1.. run scoreboard players set #target_kills cp_state 20
execute unless score #time_limit_sec cp_state matches 1.. run scoreboard players set #time_limit_sec cp_state 900
execute unless score #item_spawn_interval_sec cp_state matches 1.. run scoreboard players set #item_spawn_interval_sec cp_state 20
execute unless score #item_max_on_field cp_state matches 1.. run scoreboard players set #item_max_on_field cp_state 6
execute unless score #min_players cp_state matches 1.. run scoreboard players set #min_players cp_state 2
execute unless score #item_power_heart cp_state matches 0.. run scoreboard players set #item_power_heart cp_state 1
execute unless score #item_swift_feather cp_state matches 0.. run scoreboard players set #item_swift_feather cp_state 1
execute unless score #item_leap_foot cp_state matches 0.. run scoreboard players set #item_leap_foot cp_state 1
execute unless score #item_archer_string cp_state matches 0.. run scoreboard players set #item_archer_string cp_state 1
execute unless score #item_ruin_sword cp_state matches 0.. run scoreboard players set #item_ruin_sword cp_state 1
execute unless score #item_healing_water cp_state matches 0.. run scoreboard players set #item_healing_water cp_state 1
execute unless score #item_iron_pill cp_state matches 0.. run scoreboard players set #item_iron_pill cp_state 1
execute unless score #item_veil cp_state matches 0.. run scoreboard players set #item_veil cp_state 1
scoreboard players set #const_60 cp_state 60

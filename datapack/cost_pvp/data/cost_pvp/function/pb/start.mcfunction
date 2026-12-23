# Arena dimension only: ignore calls from outside (chat trigger, console, other dimensions).
execute unless dimension cost_pvp:arena run return 0
execute if score #phase cp_state matches 1 run tellraw @s {text:"すでに試合中です。",color:"red"}
execute if score #phase cp_state matches 1 run return 0
scoreboard players set #participant_count cp_state 0
execute as @a[tag=cp_participant] run scoreboard players add #participant_count cp_state 1
execute if score #participant_count cp_state < #min_players cp_state run tellraw @s [{text:"参加者が足りません。必要人数: ",color:"red"},{score:{name:"#min_players",objective:"cp_state"},color:"red"},{text:" / 現在: ",color:"red"},{score:{name:"#participant_count",objective:"cp_state"},color:"red"}]
execute if score #participant_count cp_state < #min_players cp_state run return 0
scoreboard players set #phase cp_state 1
scoreboard players set #red_kills cp_state 0
scoreboard players set #blue_kills cp_state 0
scoreboard players set #red_count cp_state 0
scoreboard players set #blue_count cp_state 0
scoreboard players operation #time_left_sec cp_state = #time_limit_sec cp_state
scoreboard players set #tick_counter cp_state 0
scoreboard players operation #item_spawn_countdown cp_state = #item_spawn_interval_sec cp_state
tag @a[tag=cp_participant] remove cp_assigned
scoreboard players set @a[tag=cp_participant] cp_kills 0
scoreboard players set @a[tag=cp_participant] cp_deaths 0
scoreboard players set @a[tag=cp_participant] cp_streak 0
scoreboard players set @a[tag=cp_participant] cp_respawn_pending -1
execute as @a[tag=cp_participant] store result score @s cp_last_kills run scoreboard players get @s cp_kills_raw
execute as @a[tag=cp_participant] store result score @s cp_last_deaths run scoreboard players get @s cp_deaths_raw
execute as @a[tag=cp_participant,scores={cp_team_pref=1}] run function cost_pvp:game/assign_red
execute as @a[tag=cp_participant,scores={cp_team_pref=2}] run function cost_pvp:game/assign_blue
function cost_pvp:game/assign_random
execute in cost_pvp:arena run kill @e[type=minecraft:item,tag=cp_cost_item]
execute as @a[tag=cp_participant,scores={cp_team=1}] run function cost_pvp:player/prepare_red
execute as @a[tag=cp_participant,scores={cp_team=2}] run function cost_pvp:player/prepare_blue
scoreboard objectives setdisplay sidebar cp_sidebar
function cost_pvp:game/update_sidebar
execute store result bossbar cost_pvp:time max run scoreboard players get #time_limit_sec cp_state
execute store result bossbar cost_pvp:time value run scoreboard players get #time_left_sec cp_state
bossbar set cost_pvp:time players @a[tag=cp_participant]
bossbar set cost_pvp:time visible true
function cost_pvp:game/update_bossbar_name
execute in cost_pvp:arena run function cost_pvp:item/spawn_random
execute in cost_pvp:arena run function cost_pvp:item/spawn_random
execute in cost_pvp:arena run function cost_pvp:item/spawn_random
execute in cost_pvp:arena run function cost_pvp:item/spawn_random
title @a[tag=cp_participant] times 10 40 10
title @a[tag=cp_participant] title {text:"試合開始",color:"gold",bold:true}
tellraw @a [{text:"[cost_pvp] ",color:"gold"},{text:"試合開始！ 目標キル数 ",color:"white"},{score:{name:"#target_kills",objective:"cp_state"},color:"yellow"},{text:" / 制限時間 ",color:"white"},{score:{name:"#time_limit_sec",objective:"cp_state"},color:"yellow"},{text:"秒",color:"white"}]

bossbar set cost_pvp:time visible false
bossbar set cost_pvp:time players
scoreboard objectives setdisplay sidebar
execute in cost_pvp:arena run kill @e[type=minecraft:item,tag=cp_cost_item]
execute as @a[tag=cp_participant] run function cost_pvp:player/clear_cost_effects
clear @a[tag=cp_participant]
gamemode adventure @a[tag=cp_participant]
execute as @a[tag=cp_participant] in cost_pvp:arena run tp @s 0.5 91 0.5 180 0
tag @a[tag=cp_participant] remove cp_assigned
team leave @a[tag=cp_participant]
scoreboard players set @a[tag=cp_participant] cp_respawn_pending -1

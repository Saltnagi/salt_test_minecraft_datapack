execute as @a[tag=cp_participant] if score @s cp_kills_raw > @s cp_last_kills run function cost_pvp:game/on_kill
execute if score #phase cp_state matches 1 as @a[tag=cp_participant] if score @s cp_deaths_raw > @s cp_last_deaths run function cost_pvp:game/on_death
execute as @a[tag=cp_participant,scores={cp_respawn_pending=1..}] unless entity @s[nbt={Health:0.0f}] run scoreboard players remove @s cp_respawn_pending 1
execute as @a[tag=cp_participant,scores={cp_respawn_pending=0}] if entity @s[tag=cp_assigned] run function cost_pvp:player/respawn
scoreboard players add #tick_counter cp_state 1
execute if score #tick_counter cp_state matches 20.. run function cost_pvp:game/second

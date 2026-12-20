# 跳躍の足
advancement revoke @s only cost_pvp:use/leap_foot
execute unless score #phase cp_state matches 1 run return 0
attribute @s minecraft:jump_strength modifier remove cost_pvp:leap_foot_jump
attribute @s minecraft:jump_strength modifier add cost_pvp:leap_foot_jump 0.35 add_value
attribute @s minecraft:fall_damage_multiplier modifier remove cost_pvp:leap_foot_fall
attribute @s minecraft:fall_damage_multiplier modifier add cost_pvp:leap_foot_fall 1 add_value
tellraw @s {text:"跳躍の足を使用した",color:"green"}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2

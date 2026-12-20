# 剛力の心臓
advancement revoke @s only cost_pvp:use/power_heart
execute unless score #phase cp_state matches 1 run return 0
attribute @s minecraft:attack_damage modifier remove cost_pvp:power_heart_attack
attribute @s minecraft:attack_damage modifier add cost_pvp:power_heart_attack 2 add_value
attribute @s minecraft:max_health modifier remove cost_pvp:power_heart_health
attribute @s minecraft:max_health modifier add cost_pvp:power_heart_health -4 add_value
tellraw @s {text:"剛力の心臓を使用した",color:"red"}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2

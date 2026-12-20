# 回復の聖水
advancement revoke @s only cost_pvp:use/healing_water
execute unless score #phase cp_state matches 1 run return 0
effect give @s minecraft:instant_health 1 1 true
effect give @s minecraft:regeneration 10 1 true
effect give @s minecraft:slowness 20 1 true
tellraw @s {text:"回復の聖水を使用した",color:"light_purple"}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2

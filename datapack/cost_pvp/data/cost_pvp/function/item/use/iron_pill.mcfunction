# 鉄壁の丸薬
advancement revoke @s only cost_pvp:use/iron_pill
execute unless score #phase cp_state matches 1 run return 0
effect give @s minecraft:resistance 30 0 true
effect give @s minecraft:absorption 30 1 true
effect give @s minecraft:slowness 30 0 true
tellraw @s {text:"鉄壁の丸薬を使用した",color:"gray"}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2

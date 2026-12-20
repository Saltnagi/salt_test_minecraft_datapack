# 透明のヴェール
advancement revoke @s only cost_pvp:use/veil
execute unless score #phase cp_state matches 1 run return 0
effect give @s minecraft:invisibility 20 0 true
effect give @s minecraft:glowing 20 0 true
tellraw @s {text:"透明のヴェールを使用した",color:"dark_aqua"}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2

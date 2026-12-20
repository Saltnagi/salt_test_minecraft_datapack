# 破滅の大剣の核
advancement revoke @s only cost_pvp:use/ruin_sword
execute unless score #phase cp_state matches 1 run return 0
give @s minecraft:netherite_sword[minecraft:max_damage=5,minecraft:damage=0,minecraft:custom_data={cp_cost_reward:"ruin_sword"},minecraft:custom_name={text:"破滅の大剣",color:"dark_red",italic:false},minecraft:lore=[{text:"高火力 / 耐久5",color:"gray",italic:false}]] 1
attribute @s minecraft:max_health modifier remove cost_pvp:ruin_sword_health
attribute @s minecraft:max_health modifier add cost_pvp:ruin_sword_health -6 add_value
tellraw @s {text:"破滅の大剣の核を使用した",color:"dark_red"}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2

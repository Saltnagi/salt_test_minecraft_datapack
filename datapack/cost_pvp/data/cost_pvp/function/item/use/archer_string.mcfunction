# 狙撃手の弦
advancement revoke @s only cost_pvp:use/archer_string
execute unless score #phase cp_state matches 1 run return 0
give @s minecraft:bow[minecraft:enchantments={"minecraft:power":2},minecraft:max_damage=10,minecraft:damage=0,minecraft:custom_data={cp_cost_reward:"archer_bow"},minecraft:custom_name={text:"狙撃手の弓",color:"yellow",italic:false},minecraft:lore=[{text:"射撃強化II / 耐久10",color:"gray",italic:false}]] 1
attribute @s minecraft:movement_speed modifier remove cost_pvp:archer_string_speed
attribute @s minecraft:movement_speed modifier add cost_pvp:archer_string_speed -0.15 add_multiplied_base
tellraw @s {text:"狙撃手の弦を使用した",color:"yellow"}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2

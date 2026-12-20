# 疾風の羽根
advancement revoke @s only cost_pvp:use/swift_feather
execute unless score #phase cp_state matches 1 run return 0
attribute @s minecraft:movement_speed modifier remove cost_pvp:swift_feather_speed
attribute @s minecraft:movement_speed modifier add cost_pvp:swift_feather_speed 0.25 add_multiplied_base
attribute @s minecraft:attack_damage modifier remove cost_pvp:swift_feather_attack
attribute @s minecraft:attack_damage modifier add cost_pvp:swift_feather_attack -1 add_value
tellraw @s {text:"疾風の羽根を使用した",color:"aqua"}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2

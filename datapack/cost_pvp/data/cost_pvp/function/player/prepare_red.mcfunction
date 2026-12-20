clear @s
function cost_pvp:player/clear_cost_effects
gamemode adventure @s
execute in cost_pvp:arena run tp @s -27.5 64 0.5 -90 0
execute in cost_pvp:arena run spawnpoint @s -28 64 0
function cost_pvp:player/give_kit
effect give @s minecraft:instant_health 1 10 true
effect give @s minecraft:saturation 1 10 true
effect give @s minecraft:resistance 2 4 true

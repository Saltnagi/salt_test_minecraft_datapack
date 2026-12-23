# Build arena (64x64, floor y=63) and lobby (y=90) in cost_pvp:arena
forceload add -32 -32 31 31
execute in cost_pvp:arena run worldborder center 0 0
execute in cost_pvp:arena run worldborder set 64
fill -32 64 -32 -1 75 -1 minecraft:air
fill -32 63 -32 -1 63 -1 minecraft:stone_bricks
fill -32 64 0 -1 75 31 minecraft:air
fill -32 63 0 -1 63 31 minecraft:stone_bricks
fill 0 64 -32 31 75 -1 minecraft:air
fill 0 63 -32 31 63 -1 minecraft:stone_bricks
fill 0 64 0 31 75 31 minecraft:air
fill 0 63 0 31 63 31 minecraft:stone_bricks
fill -32 63 -32 -1 63 31 minecraft:red_concrete
fill 0 63 -32 31 63 31 minecraft:blue_concrete
fill -2 63 -32 1 63 31 minecraft:quartz_block
fill -32 64 -32 -32 70 31 minecraft:barrier
fill 31 64 -32 31 70 31 minecraft:barrier
fill -32 64 -32 31 70 -32 minecraft:barrier
fill -32 64 31 31 70 31 minecraft:barrier
fill -30 63 -3 -26 63 2 minecraft:redstone_block
fill 25 63 -3 29 63 2 minecraft:lapis_block
fill -1 64 -18 0 67 -6 minecraft:cobblestone_wall
fill -1 64 5 0 67 17 minecraft:cobblestone_wall
fill -18 64 -1 -7 67 0 minecraft:cobblestone_wall
fill 6 64 -1 17 67 0 minecraft:cobblestone_wall
fill -9 64 -9 -8 68 -8 minecraft:stone_bricks
fill -20 64 -20 -18 65 -18 minecraft:oak_planks
fill -20 66 -20 -18 66 -18 minecraft:oak_slab
fill -9 64 8 -8 68 9 minecraft:stone_bricks
fill -20 64 18 -18 65 20 minecraft:oak_planks
fill -20 66 18 -18 66 20 minecraft:oak_slab
fill 8 64 -9 9 68 -8 minecraft:stone_bricks
fill 18 64 -20 20 65 -18 minecraft:oak_planks
fill 18 66 -20 20 66 -18 minecraft:oak_slab
fill 8 64 8 9 68 9 minecraft:stone_bricks
fill 18 64 18 20 65 20 minecraft:oak_planks
fill 18 66 18 20 66 20 minecraft:oak_slab
fill -8 90 -5 7 90 4 minecraft:quartz_block
fill -8 91 -5 7 94 -5 minecraft:stone_bricks
fill -8 91 4 7 94 4 minecraft:barrier
fill -8 91 -5 -8 94 4 minecraft:barrier
fill 7 91 -5 7 94 4 minecraft:barrier
fill -8 95 -5 7 95 4 minecraft:barrier
setblock -6 92 -5 minecraft:lime_concrete
setblock -6 92 -6 minecraft:command_block[facing=south]{Command:"execute as @p[distance=..5] run function cost_pvp:pb/join_random",auto:0b}
setblock -6 92 -4 minecraft:oak_button[face=wall,facing=south]
setblock -3 92 -5 minecraft:red_concrete
setblock -3 92 -6 minecraft:command_block[facing=south]{Command:"execute as @p[distance=..5] run function cost_pvp:pb/join_red",auto:0b}
setblock -3 92 -4 minecraft:oak_button[face=wall,facing=south]
setblock 0 92 -5 minecraft:blue_concrete
setblock 0 92 -6 minecraft:command_block[facing=south]{Command:"execute as @p[distance=..5] run function cost_pvp:pb/join_blue",auto:0b}
setblock 0 92 -4 minecraft:oak_button[face=wall,facing=south]
setblock 3 92 -5 minecraft:yellow_concrete
setblock 3 92 -6 minecraft:command_block[facing=south]{Command:"execute as @p[distance=..5] run function cost_pvp:pb/start",auto:0b}
setblock 3 92 -4 minecraft:oak_button[face=wall,facing=south]
setblock 6 92 -5 minecraft:gray_concrete
setblock 6 92 -6 minecraft:command_block[facing=south]{Command:"execute as @p[distance=..5] run function cost_pvp:pb/leave",auto:0b}
setblock 6 92 -4 minecraft:oak_button[face=wall,facing=south]

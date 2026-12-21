# Trigger buttons (chat menu), enabled only for players inside the arena dimension
# so people elsewhere on a multiplayer server cannot join/start via /trigger.
# Physical lobby buttons call the same functions.
scoreboard players enable @a[predicate=cost_pvp:in_arena] cp_join
scoreboard players enable @a[predicate=cost_pvp:in_arena] cp_red
scoreboard players enable @a[predicate=cost_pvp:in_arena] cp_blue
scoreboard players enable @a[predicate=cost_pvp:in_arena] cp_leave
scoreboard players enable @a[predicate=cost_pvp:in_arena] cp_start
scoreboard players enable @a[predicate=cost_pvp:in_arena] cp_menu
execute as @a[predicate=cost_pvp:in_arena,scores={cp_join=1..}] run function cost_pvp:pb/join_random
execute as @a[predicate=cost_pvp:in_arena,scores={cp_red=1..}] run function cost_pvp:pb/join_red
execute as @a[predicate=cost_pvp:in_arena,scores={cp_blue=1..}] run function cost_pvp:pb/join_blue
execute as @a[predicate=cost_pvp:in_arena,scores={cp_leave=1..}] run function cost_pvp:pb/leave
execute as @a[predicate=cost_pvp:in_arena,scores={cp_start=1..}] run function cost_pvp:pb/start
execute as @a[predicate=cost_pvp:in_arena,scores={cp_menu=1..}] run function cost_pvp:pb/menu
scoreboard players set @a cp_join 0
scoreboard players set @a cp_red 0
scoreboard players set @a cp_blue 0
scoreboard players set @a cp_leave 0
scoreboard players set @a cp_start 0
scoreboard players set @a cp_menu 0
# Remove dropped initial-kit items inside the arena only, so the arena does not
# fill with clutter and normal play outside is unaffected.
# Cost items are not tagged cp_kit, so they drop and remain as specified.
execute in cost_pvp:arena run kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{cp_kit:1b}}}}]
execute if score #phase cp_state matches 1 run function cost_pvp:game/tick

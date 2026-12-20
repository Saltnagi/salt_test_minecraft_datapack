scoreboard players operation @s cp_tmp = @s cp_kills_raw
scoreboard players operation @s cp_tmp -= @s cp_last_kills
scoreboard players operation @s cp_kills += @s cp_tmp
scoreboard players operation @s cp_streak += @s cp_tmp
execute if score @s cp_team matches 1 run scoreboard players operation #red_kills cp_state += @s cp_tmp
execute if score @s cp_team matches 2 run scoreboard players operation #blue_kills cp_state += @s cp_tmp
execute store result score @s cp_last_kills run scoreboard players get @s cp_kills_raw
tellraw @a [{text:"[cost_pvp] ",color:"gold"},{selector:"@s"},{text:" がキル！ 赤 ",color:"white"},{score:{name:"#red_kills",objective:"cp_state"},color:"red"},{text:" - 青 ",color:"white"},{score:{name:"#blue_kills",objective:"cp_state"},color:"blue"}]
execute if score @s cp_streak matches 3 run tellraw @a [{text:"[cost_pvp] ",color:"gold"},{selector:"@s"},{text:" が3連続キル！",color:"yellow",bold:true}]
execute if score @s cp_streak matches 5 run tellraw @a [{text:"[cost_pvp] ",color:"gold"},{selector:"@s"},{text:" が5連続キル！",color:"gold",bold:true}]
execute if score @s cp_streak matches 10 run tellraw @a [{text:"[cost_pvp] ",color:"gold"},{selector:"@s"},{text:" が10連続キル！",color:"dark_red",bold:true}]
function cost_pvp:game/update_sidebar
function cost_pvp:game/check_win

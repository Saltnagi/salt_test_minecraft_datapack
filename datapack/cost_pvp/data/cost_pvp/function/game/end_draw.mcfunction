execute unless score #phase cp_state matches 1 run return 0
scoreboard players set #phase cp_state 0
title @a[tag=cp_participant] times 10 60 20
title @a[tag=cp_participant] title {text:"引き分け",color:"gray",bold:true}
tellraw @a [{text:"[cost_pvp] ",color:"gold"},{text:"引き分け 赤 ",color:"gray",bold:true},{score:{name:"#red_kills",objective:"cp_state"},color:"red"},{text:" - 青 ",color:"white"},{score:{name:"#blue_kills",objective:"cp_state"},color:"blue"}]
function cost_pvp:game/cleanup

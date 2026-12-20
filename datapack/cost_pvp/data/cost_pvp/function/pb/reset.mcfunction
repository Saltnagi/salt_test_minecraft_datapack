scoreboard players set #phase cp_state 0
function cost_pvp:game/cleanup
tag @a remove cp_participant
tag @a remove cp_assigned
team leave @a
tellraw @a {text:"[cost_pvp] リセットしました。",color:"yellow"}

# Arena dimension only: ignore calls from outside (chat trigger, console, other dimensions).
execute unless dimension cost_pvp:arena run return 0
execute if score #phase cp_state matches 1 run tellraw @s {text:"試合中は途中参加できません。",color:"red"}
execute if score #phase cp_state matches 1 run return 0
tag @s add cp_participant
scoreboard players set @s cp_team_pref 0
tellraw @a [{text:"[cost_pvp] ",color:"gold"},{selector:"@s"},{text:" がランダム参加で参加登録しました。",color:"green"}]
playsound minecraft:block.note_block.pling player @s ~ ~ ~ 0.7 1.4

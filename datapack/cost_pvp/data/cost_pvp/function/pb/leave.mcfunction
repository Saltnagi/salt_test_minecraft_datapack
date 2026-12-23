# Arena dimension only: ignore calls from outside (chat trigger, console, other dimensions).
execute unless dimension cost_pvp:arena run return 0
execute if score #phase cp_state matches 1 run tellraw @s {text:"試合中は参加取消できません。退出した場合はそれまでの記録で判断します。",color:"red"}
execute if score #phase cp_state matches 1 run return 0
tag @s remove cp_participant
team leave @s
tellraw @s {text:"参加登録を取り消しました。",color:"gray"}

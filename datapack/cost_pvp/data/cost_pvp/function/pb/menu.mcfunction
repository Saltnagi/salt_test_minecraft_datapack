# Arena dimension only: ignore calls from outside (chat trigger, console, other dimensions).
execute unless dimension cost_pvp:arena run return 0
tellraw @s {text:"=== cost_pvp ロビー ===",color:"gold",bold:true}
tellraw @s [{text:"[参加（ランダム）] ",color:"green",bold:true,click_event:{action:"run_command",command:"/trigger cp_join"}},{text:"[赤チーム希望] ",color:"red",bold:true,click_event:{action:"run_command",command:"/trigger cp_red"}},{text:"[青チーム希望] ",color:"blue",bold:true,click_event:{action:"run_command",command:"/trigger cp_blue"}}]
tellraw @s [{text:"[ゲーム開始] ",color:"yellow",bold:true,click_event:{action:"run_command",command:"/trigger cp_start"}},{text:"[参加取消] ",color:"gray",click_event:{action:"run_command",command:"/trigger cp_leave"}}]
tellraw @s {text:"物理ボタンは左から ランダム参加 / 赤希望 / 青希望 / 開始 / 参加取消 です。",color:"gray"}
tellraw @s {text:"注意: 試合開始時にインベントリは消去されます。",color:"red"}

# cost_pvp 設定コマンド
tellraw @s {text:"=== cost_pvp 設定コマンド ===",color:"gold",bold:true}
tellraw @s {text:"目標キル数: /scoreboard players set #target_kills cp_state 20",color:"white"}
tellraw @s {text:"制限時間(秒): /scoreboard players set #time_limit_sec cp_state 900",color:"white"}
tellraw @s {text:"アイテム出現間隔(秒): /scoreboard players set #item_spawn_interval_sec cp_state 20",color:"white"}
tellraw @s {text:"フィールド上のアイテム上限: /scoreboard players set #item_max_on_field cp_state 6",color:"white"}
tellraw @s {text:"最少人数(ソロテストは1): /scoreboard players set #min_players cp_state 2",color:"white"}
tellraw @s {text:"剛力の心臓 有効1/無効0: /scoreboard players set #item_power_heart cp_state 1",color:"gray"}
tellraw @s {text:"疾風の羽根 有効1/無効0: /scoreboard players set #item_swift_feather cp_state 1",color:"gray"}
tellraw @s {text:"跳躍の足 有効1/無効0: /scoreboard players set #item_leap_foot cp_state 1",color:"gray"}
tellraw @s {text:"狙撃手の弦 有効1/無効0: /scoreboard players set #item_archer_string cp_state 1",color:"gray"}
tellraw @s {text:"破滅の大剣の核 有効1/無効0: /scoreboard players set #item_ruin_sword cp_state 1",color:"gray"}
tellraw @s {text:"回復の聖水 有効1/無効0: /scoreboard players set #item_healing_water cp_state 1",color:"gray"}
tellraw @s {text:"鉄壁の丸薬 有効1/無効0: /scoreboard players set #item_iron_pill cp_state 1",color:"gray"}
tellraw @s {text:"透明のヴェール 有効1/無効0: /scoreboard players set #item_veil cp_state 1",color:"gray"}

function cost_pvp:load
execute in cost_pvp:arena run gamerule immediate_respawn true
execute in cost_pvp:arena run gamerule keep_inventory false
execute in cost_pvp:arena run gamerule natural_health_regeneration true
execute in cost_pvp:arena run gamerule pvp true
execute in cost_pvp:arena run gamerule command_blocks_work true
execute in cost_pvp:arena run gamerule spawn_mobs false
execute in cost_pvp:arena run gamerule advance_time false
execute in cost_pvp:arena run gamerule advance_weather false
execute in cost_pvp:arena run function cost_pvp:admin/build
scoreboard players set #built cp_state 1
tellraw @a {text:"[cost_pvp] セットアップ完了。/function cost_pvp:pb/enter_lobby でロビーへ移動できます。",color:"green"}
tellraw @a {text:"注意: ゲームルールはアリーナ指定で設定しましたが、シングルプレイ（バニラ）では全ディメンション共通です。Spigotではワールドごとに分かれます。",color:"yellow"}

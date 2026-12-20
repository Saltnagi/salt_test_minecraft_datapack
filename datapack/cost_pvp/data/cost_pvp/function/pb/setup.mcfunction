function cost_pvp:load
gamerule immediate_respawn true
gamerule keep_inventory false
gamerule natural_health_regeneration true
gamerule pvp true
gamerule command_blocks_work true
gamerule spawn_mobs false
gamerule advance_time false
gamerule advance_weather false
execute in cost_pvp:arena run function cost_pvp:admin/build
scoreboard players set #built cp_state 1
tellraw @a {text:"[cost_pvp] セットアップ完了。/function cost_pvp:pb/enter_lobby でロビーへ移動できます。",color:"green"}
tellraw @a {text:"注意: setupはワールド全体のゲームルール（即時リスポーン、モブ湧き停止など）を変更します。",color:"yellow"}

execute unless entity @a[tag=cp_participant,tag=!cp_assigned,scores={cp_team_pref=0}] run return 0
tag @a remove cp_pick
tag @r[tag=cp_participant,tag=!cp_assigned,scores={cp_team_pref=0}] add cp_pick
execute as @a[tag=cp_pick,limit=1] run function cost_pvp:game/assign_random_one
tag @a remove cp_pick
execute if entity @a[tag=cp_participant,tag=!cp_assigned,scores={cp_team_pref=0}] run function cost_pvp:game/assign_random

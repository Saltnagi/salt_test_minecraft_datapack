# cost_pvp

Minecraft Java Edition 26.3 向けの PvP ミニゲーム用データパック（開発中）。

戦闘エリアに落ちている「デメリットを背負う代わりにメリットを得る」アイテムを拾い、使うタイミングを選んで、相手チームより先に目標キル数へ到達することを目指す。

## 前提

- Minecraft: Java Edition 26.3
- サーバー: Spigot 26.3 を想定（まずシングルプレイでテスト）
- MOD: 使用しない
- リソースパック: 独自テクスチャ用に任意（現時点では骨組みのみ）

## 構成

- `datapack/cost_pvp/` — データパック本体
- `resourcepack/cost_pvp_resources/` — リソースパック（任意・骨組み）
- `docs/SPEC.md` — 仕様
- `docs/TESTING.md` — テスト手順とチェックリスト

## シングルプレイでの試し方

1. Java Edition 26.3 で、チートを許可した新規ワールドを作る。
2. ワールドフォルダの `datapacks` に `datapack/cost_pvp` フォルダ（またはそのZIP）を入れる。
   - ZIPにする場合は、ZIPの直下に `pack.mcmeta` と `data` が来るようにする。
3. ワールドを一度閉じて開き直す（ディメンション追加は `/reload` では反映されない）。実験的設定の警告が出たら確認する。
4. ゲーム内で次を実行する。

```mcfunction
/function cost_pvp:pb/setup
/function cost_pvp:pb/enter_lobby
```

5. ロビーの物理ボタン、またはチャットメニューで参加登録する。
   - ボタンは左から「ランダム参加 / 赤希望 / 青希望 / 開始 / 参加取消」。
6. ソロで試す場合は、最少人数を1にしてから開始する。

```mcfunction
/scoreboard players set #min_players cp_state 1
/scoreboard players set #target_kills cp_state 3
/scoreboard players set #time_limit_sec cp_state 300
```

注意:

- `setup` のゲームルールは `execute in cost_pvp:arena` でアリーナ指定にしてある。Spigotではワールドごとに分かれるため通常プレイ側には付かないが、シングルプレイ（バニラ）ではゲームルールが全ディメンション共通のため、テスト用ワールドで使うこと。
- 試合開始時に参加者のインベントリは消去される。
- 元に戻す場合は `/function cost_pvp:pb/reset` を実行する。ゲームルールは自動では戻らない。

## ゲーム内コマンド（pbフォルダ）

ゲーム内で直接使う入口コマンドは、データパック内の `data/cost_pvp/function/pb/` にまとめている。

```mcfunction
/function cost_pvp:pb/setup
/function cost_pvp:pb/enter_lobby
/function cost_pvp:pb/menu
/function cost_pvp:pb/join_random
/function cost_pvp:pb/join_red
/function cost_pvp:pb/join_blue
/function cost_pvp:pb/leave
/function cost_pvp:pb/start
/function cost_pvp:pb/reset
/function cost_pvp:pb/config_help
```

## 設定コマンド

ゲーム内で `/function cost_pvp:pb/config_help` を実行すると一覧が出る。主なもの:

```mcfunction
/scoreboard players set #target_kills cp_state 20
/scoreboard players set #time_limit_sec cp_state 900
/scoreboard players set #item_spawn_interval_sec cp_state 20
/scoreboard players set #item_max_on_field cp_state 6
/scoreboard players set #min_players cp_state 2
# アイテム種類の有効1 / 無効0（例: 破滅の大剣の核を無効化）
/scoreboard players set #item_ruin_sword cp_state 0
```

## Spigotサーバーでの注意

サークルサーバーは Spigot 26.3。データパック定義のカスタムディメンションがSpigotでそのまま使えるかは未検証のため、まずテスト用ワールド／バックアップ上で確認すること。手順は `docs/TESTING.md` を参照。

## リポジトリについて

このリポジトリは Muse の開発フロー確認用の公開テストリポジトリ。
サークル用リポジトリ `cost_pvp` は、ローカルで完成させてから、森田さんの許可を得て作成する。

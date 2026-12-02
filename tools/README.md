# 概要
本ディレクトリには、Exastroの開発するにあたっての共通的なツールを格納しています

# ツール一覧

| ファイル | 説明 |
| ---- | ---- |
| exastro-backyard-process-start.sh | exastro-it-automation の ita-by-xxxx のコンテナ群のprocessを起動します。 |
| exastro-backyard-process-stop.sh  | exastro-it-automation の ita-by-xxxx のコンテナ群のprocessを停止します。 |
| exastro-container-stop.sh | exastro-it-automation, exastro-platformのコンテナを停止します。<br>コンテナの停止を行うことで再ビルドを誘導します。<br>VSCODEが切断されるので、VSCODEでWindowを再度開くを選択すると再ビルドされます。 |
| exastro-volumes-backup.sh | volumeのコールドバックアップを取得します。バックアップ中はDB等のコンテナが停止されます。<br>バックアップは、`/workspace/exastro-devcontainer/tools/.backup`配下に作成されます。 |
| exastro-volumes-initialize-and-stop.sh | volumeを初期化してコンテナを停止します。<br>VSCODEが切断されるので、VSCODEでWindowを再度開くを選択すると再ビルド＋初期化が行われます。 |
| exastro-volumes-restore.sh | パラメータで指定したバックアップファイルでリストアします。<br>パラメータを省略した時は一番最後にバックアップしたバックアップファイルでリストアします。<br>リストア中はDB等のコンテナが停止されます。<br> |
| ssh-servers/ssh-servers-up.sh | 試験用のsshサーバーを起動します。<br>使用方法の詳細は後述 |
| ssh-servers/ssh-servers-post-device-list.sh | 機器一覧に試験用のsshサーバーを登録します。<br>使用方法の詳細は後述 |


# ssh-serversの使用方法
1. `ssh-servers/.env.sample`をコピーして`ssh-servers/.env`ファイルを作成します。
1. `ssh-servers/.env`を自分の環境に合わせて修正します。以下は主に変更・確認が必要な設定項目です。
    | 項目 | 説明 |
    | ---- | ---- |
    | `HOST_SERVER_IP` | 動作させているサーバーのIPアドレス |
    | `EXASTRO_ORG_ID` | 試験先のオーガナイゼーションID（機器一覧の登録先） |
    | `EXASTRO_WS_ID`  | 試験先のワークスペースID（機器一覧の登録先） |
    | `EXASTRO_USER_NAME` | 機器一覧の登録を行うためのユーザー |
    | `EXASTRO_USER_PASSWORD` | 機器一覧の登録を行うためのユーザーのパスワード |
    | `DOCKER_COMPOSE_COMMAND` | docker composeのコマンド |

1. `ssh-servers/ssh-servers-up.sh`を実行してsshサーバーのコンテナを起動します。※起動済みの場合は再起動します（初期化される）

1. `ssh-servers/ssh-servers-post-device-list.sh`を実行してsshサーバーのコンテナへの接続情報を機器一覧に登録します。


#!bin/bash

cat <<EOS
-------------------------
-- バックアップ取得 開始
-------------------------
EOS

#################
## 変数
#################
MYSQL_USER=root
MYSQL_PASSWORD=Atto1234!

################
## 処理開始
################

# スクリプトがあるフォルダを基準に取得
SCRIPT_DIR=$(cd $(dirname $0); pwd)

# DockerComposeルートに移動(docker-compose.ymlを使用してコマンドをたたくため、その階層に移動)
cd ${SCRIPT_DIR}/../
pwd

# 現在時刻からファイル名を生成
NOW_STRING=`date '+%Y%m%d_%H%M_%S'`
BACKUP_FILE_NAME="growi-backup-${NOW_STRING}.tar.gz"

## バックアップタスクを実行
## -Tオプションがないとcronで実行出来ない(https://qiita.com/nasutaro211/items/513b351ee057ec19f8b0)
echo "バックアップ実行"
/snap/bin/docker compose run -T --rm backup-container tar -zcvf "/backup/${BACKUP_FILE_NAME}" -C "/backup_target" "./"

echo "以下にバックアップを移動"
echo BackupTask/backups/${BACKUP_FILE_NAME}


cat <<EOS
-------------------------
-- バックアップ取得 終了
-------------------------
EOS
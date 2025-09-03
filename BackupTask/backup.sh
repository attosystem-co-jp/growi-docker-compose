# backuptaskフォルダのパスを取得
SCRIPT_DIR=$(cd $(dirname $0); pwd)

cd ${SCRIPT_DIR}

# -------------- バックアップスクリプト実行 ---------------
sh 01_get_backup.sh
sh 02_trush_old_backup.sh
sh 03_push_backup_to_nas.sh


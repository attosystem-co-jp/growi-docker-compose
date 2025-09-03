# backuptaskフォルダのパスを取得
SCRIPT_DIR=$(cd $(dirname $0); pwd)

cd ${SCRIPT_DIR}

# プロジェクトルートに移動(docker-compose.ymlを使用してコマンドをたたくため、その階層に移動)
cd ${SCRIPT_DIR}/../
pwd

RESTORE_FILE_NAME="backup.tar.gz"
LOCAL_RESTORE_FILE="BackupTask/restore/${RESTORE_FILE_NAME}"

if [ ! -f ${LOCAL_RESTORE_FILE} ]; then
    echo "復元用ファイルが見つかりません ${LOCAL_RESTORE_FILE}"
    exit;
fi

read -p "現在のデータは破棄されますが、復元を実行してよろしいですか? (y/N): " yn
# yes(yY)以外の場合は中止
case "$yn" in [yY]*) ;; *) echo "abort." ; exit ;; esac

#
echo "復元を実行します"

# レストアコマンド
/snap/bin/docker compose run --rm backup-container tar -zxvf /restore/backup.tar.gz -C /backup_target/

#!bin/bash
cat <<EOS
-------------------------
-- NASへバックアップ転送 開始
-------------------------
EOS

SCRIPT_DIR=$(cd $(dirname $0); pwd)
cd $SCRIPT_DIR

USERNAME=infra
PASSWORD=aZue43AD
HOSTNAME=192.168.87.240

SOURCE="./backups"

# SOURCE="backup"
DIST="/sataraid1/SystemBackup/社内インフラ/Growi"

echo "NAS02へバックアップファイルを転送"
lftp -d -u $USERNAME,$PASSWORD $HOSTNAME -e "\
  mirror \
  --reverse \
  --delete \
  --only-newer \
  -X .DS_Store \
  $SOURCE \
  $DIST; \
  exit"

cat <<EOS
-------------------------
-- NASへバックアップ転送 終了
-------------------------
EOS

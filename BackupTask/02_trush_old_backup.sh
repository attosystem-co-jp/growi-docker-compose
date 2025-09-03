#!bin/bash
cat <<EOS
-------------------------
-- 過去14日以前のファイルを削除 開始
-------------------------
EOS


SCRIPT_DIR=$(cd $(dirname $0); pwd)
cd $SCRIPT_DIR

echo "作成日が14日以上前のバックアップファイルを削除"
find ./backups -mtime +14 -name "*.tar.gz" | xargs rm -f

cat <<EOS
-------------------------
-- 過去14日以前のファイルを削除 終了
-------------------------
EOS
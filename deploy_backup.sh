#!/bin/bash
CHAT_ID="1055313277"
TOKEN="8948303678:AAGLDOnnlFqx8TEg6L5kwb0JGaBs4VLOEyM"
URL="https://api.telegram.org/bot$TOKEN/sendMessage"
send_telegram(){
curl -s -X POST "$URL" -d chat_id="$CHAT_ID" -d text="$1" > /dev/null 
}
rotate_archive(){
ls -1t backup_*.tar.gz 2>/dev/null | tail -n +6 | xargs -r rm
}
DATE=$(date +%Y-%m-%d-%H-%M)
log(){
echo "$DATE $1" >> logs.log
}
check_storage(){
df -h / | awk '(NR==2){print $5}' | sed 's/%//'
}
folder=""
create_dir(){
if [ -z "$1" ];then
mkdir -p default_backup
folder="$(pwd)/default_backup"
else 
mkdir -p $1/backups
folder="$1/backups"
fi
return $?
}
if [ $(check_storage) -gt 90 ];then
log "Ваш диск переполнен. Освободите пространство и попробуйте снова"
exit 1
else
if create_dir "$1";then
log "Папка создана"
tar -czf "$folder/backup_$DATE.tar.gz" "$folder"
ARCHIVE="$folder/backup_$DATE.tar.gz"
rotate_archive
log "Архив создан"
send_telegram "Бэкап  создан $ARCHIVE. Размер $(stat -c %s $ARCHIVE)" 
else
log "Папка не создана"
send_telegram "Ошибка бэкапа. Нифига не создано"
exit 1
fi
fi

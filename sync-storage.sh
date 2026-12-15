#!/bin/bash
LOG_FILE="/var/log/rsync-storage.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "[$DATE] Début de la synchronisation" >> "$LOG_FILE"

rsync -avz --delete \
  -e "ssh -i /home/ubuntu/.ssh/id_ed25519" \
  --exclude='lost+found' \
  /srv/storage/ ubuntu@172.31.39.186:/srv/storage/ >> "$LOG_FILE" 2>&1

echo "[$DATE] Fin de la synchronisation" >> "$LOG_FILE"

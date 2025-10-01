#!/bin/bash

# ===== Automation Script Demo =====

# Function: create backup folder with timestamp

create_backup_folder() {
  TIMESTAMP=$(date +%Y%m%d_%H%M%S)
  BACKUP_DIR="backup_$TIMESTAMP"
  mkdir "$BACKUP_DIR"
  echo "Create back up folder: $BACKUP_DIR"
}
# Function: copy all .txt files into backup folder
backup_txt_files() {
  local DIR=$1
  if [ ! -d "$DIR" ]; then
  echo " Backup folder $DIR does not exist!"
  return
  fi
  cp *.txt "$DIR" 2>/dev/null
  echo " Copied all .txt files to $DIR"
}
# Function: compress backup folder
compress_backup() {
  local DIR=$1
  tar -czf "${DIR}.tar.gz" "$DIR"
  echo "Compresses $DIR into ${DIR}.tar.gz"
}
# ===== Main Script =====
create_backup_folder
BACKUP_FOLDER=$(ls -td backup_* | head -1)
backup_txt_files "$BACKUP_FOLDER"
compress_backup "$BACKUP_FOLDER"
echo "Automation complete!"

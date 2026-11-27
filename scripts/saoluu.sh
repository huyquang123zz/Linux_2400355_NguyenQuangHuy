#!/bin/bash

BASE_DIR="$HOME/MSSV_HoTen_Linux"
DATA_DIR="$BASE_DIR/data"
BACKUP_DIR="$BASE_DIR/backup"
LOG_FILE="$BASE_DIR/logs/backup.log"
mkdir -p "$BACKUP_DIR" "$BASE_DIR/logs"

# Kiem tra thu muc data
if [ ! -d "$DATA_DIR" ]; then
    echo "Khong tim thay thu muc data!"
    echo "$(date) | THAT BAI | Khong co thu muc data" >> "$LOG_FILE"
    exit 1
fi

# Tao ten file sao luu
TIME=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/backup_$TIME.tar.gz"

# Nen du lieu
if tar -czf "$BACKUP_FILE" -C "$BASE_DIR" data
then
    echo "Sao luu thanh cong!"
    echo "File: $BACKUP_FILE"
    echo "$(date) | $BACKUP_FILE | THANH CONG" >> "$LOG_FILE"
else
    echo "Sao luu that bai!"
    echo "$(date) | $BACKUP_FILE | THAT BAI" >> "$LOG_FILE"
fi

echo ""
echo "===== DANH SACH FILE SAO LUU ====="
ls -lh "$BACKUP_DIR"/*.tar.gz 2>/dev/null || echo "Chua co file sao luu"
echo "Hoan tat qua trinh sao luu."

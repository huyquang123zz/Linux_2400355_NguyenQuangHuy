#!/bin/bash
LOG="$HOME/MSSV_HoTen_Linux/logs/hethong.log"

{
echo "========== KIEM TRA HE THONG =========="

echo "Ten nguoi dung: $(whoami)"

echo "Ten may tinh: $(hostname)"

echo "Ngay gio hien tai: $(date)"

echo "Phien ban Linux Kernel:"
uname -r

echo ""
echo "========== DUNG LUONG RAM =========="
free -h

echo ""
echo "========== DUNG LUONG O DIA =========="
df -h

echo ""
echo "========== KIEM TRA MANG =========="

if ping -c 4 google.com.vn
then
    echo "Co ket noi mang"
else
    echo "Khong xac nhan duoc ket noi mang"
fi

echo "===================================="
} | tee -a "$LOG"

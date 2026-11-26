#!/bin/bash

FILE="$HOME/MSSV_HoTen_Linux/data/sinhvien.txt"

# Kiem tra file du lieu
if [ ! -f "$FILE" ]; then
    echo "Khong tim thay file sinhvien.txt"
    exit 1
fi

while true
do
    echo ""
    echo "===== CHUONG TRINH QUAN LY SINH VIEN ====="
    echo "1. Hien thi danh sach sinh vien"
    echo "2. Tim kiem sinh vien theo ma"
    echo "3. Thong ke sinh vien dat va khong dat"
    echo "4. Tinh diem trung binh"
    echo "5. Hien thi sinh vien co diem cao nhat"
    echo "6. Sap xep sinh vien theo diem giam dan"
    echo "0. Thoat chuong trinh"

    read -p "Nhap lua chon: " chon

    case $chon in

    1)
        echo "===== DANH SACH SINH VIEN ====="
        cat "$FILE"
        ;;

    2)
        read -p "Nhap ma sinh vien: " ma
        awk -F',' -v ma="$ma" '$1 == ma {print; found=1}
        END {
            if (!found)
                print "Khong tim thay sinh vien"
        }' "$FILE"
        ;;

    3)
        echo "===== THONG KE SINH VIEN ====="
        awk -F',' '
        BEGIN {
            dat=0
            khongdat=0
        }
        $3 >= 5 {dat++}
        $3 < 5 {khongdat++}
        END {
            print "So sinh vien dat:", dat
            print "So sinh vien khong dat:", khongdat
        }' "$FILE"
        ;;

    4)
        echo "===== DIEM TRUNG BINH ====="
        awk -F',' '
        {tong += $3; dem++}
        END {
            if (dem > 0)
                printf "Diem trung binh: %.2f\n", tong/dem
        }' "$FILE"
        ;;

    5)
        echo "===== SINH VIEN DIEM CAO NHAT ====="
        max=$(awk -F',' 'BEGIN {m=-1}
        $3 > m {m=$3}
        END {print m}' "$FILE")

        awk -F',' -v max="$max" '$3 == max {print}' "$FILE"
        ;;

    6)
        echo "===== SAP XEP DIEM GIAM DAN ====="
        sort -t',' -k3,3nr "$FILE"
        ;;

    0)
        echo "Da thoat chuong trinh!"
        break
        ;;

    *)
        echo "Lua chon khong hop le! Vui long nhap lai."
        ;;

    esac

done

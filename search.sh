#!/bin/bash

echo "---MENU PANCARIAN FILE---"
echo "1. Cari berdasarkan nama"
echo "2. Cari berdasarkan ukuran"
echo "3. Cari berdasrkan isi"
read -p "Pilih opsi (1-3):" opsi

case $opsi in 
1)
read -p "Masukkan nama file yang dicari:" nama
find . -name "$nama"
;;
2)
read -p "Masukkan ukuran (cotoh: +1M untuk >1MB, -500K untuk 
500KB):" ukuran
find . -size "$ukuran"
;;
3)
read -p "Masukkan teks yang dicari:" teks
grep -r "$teks"
;;
*)
echo "Opsi tidak valid!"
;;
esac


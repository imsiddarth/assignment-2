#!/bin/bash
while true; do
    echo -e "\n1. Circle Area 2. Circumference 3. Rect Area 4. Square Area 5. Exit"
    read -p "Select (1-5): " ch
    case $ch in
        1) read -p "Radius: " r; echo "3.14 * $r * $r" | bc -l ;;
        2) read -p "Radius: " r; echo "2 * 3.14 * $r" | bc -l ;;
        3) read -p "L: " l; read -p "B: " b; echo "$l * $b" | bc -l ;;
        4) read -p "Side: " s; echo "$s * $s" | bc -l ;;
        5) exit 0 ;;
        *) echo "Invalid" ;;
    esac
done

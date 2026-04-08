#!/bin/bash
file="addr.txt"

while true; do
    echo -e "\n1. Create 2. View 3. Insert 4. Delete 5. Modify 6. Exit"
    read -p "Choose option: " opt

    case $opt in
        1) touch "$file" && echo "Created $file";;
        2) [ -f "$file" ] && cat "$file" || echo "File not found!";;
        3) read -p "Name: " name; read -p "Email: " mail
           echo "$name : $mail" >> "$file";;
        4) read -p "Name to delete: " name
           sed -i "/$name/d" "$file";;
        5) read -p "Name to modify: " name
           read -p "New Email: " newmail
           sed -i "s/^$name : .*/$name : $newmail/" "$file";;
        6) exit;;
        *) echo "Invalid Option";;
    esac
done

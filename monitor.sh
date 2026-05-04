#!/bin/bash

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

SERVERS_FILE="servers.txt"

echo -e "${CYAN}"
cat << "EOF"
 __     __   _____ _____ _ __  __   __      __
 \ \   / /  / ____/ ____(_)  \/  |  \ \    / /
  \ \_/ /__| (___| (___  _| \  / | __\ \  / / 
   \   / _ \\___ \\___ \| | |\/| |/ _ \ \/ /  
    | |  __/____) |___) | | |  | | (_) \  /   
    |_|\___|_____/_____/|_|_|  |_|\___/ \/    

EOF
echo -e "${NC}"
echo -e "${YELLOW}--------------------------------------------------${NC}"
echo -e "${YELLOW}       ОТЧЕТ О ДОСТУПНОСТИ СЕРВЕРОВ               ${NC}"
echo -e "${YELLOW}--------------------------------------------------${NC}"

if [ ! -f "$SERVERS_FILE" ]; then
    printf "8.8.8.8\n1.1.1.1\ngoogle.com\n" > "$SERVERS_FILE"
fi

while IFS= read -r target || [ -n "$target" ]; do
    target=$(echo "$target" | tr -d '\r')
    [[ -z "$target" || "$target" =~ ^# ]] && continue

    printf " Проверка %-20s " "$target"

    if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" ]]; then
        ping -n 1 -w 1000 "$target" > /dev/null 2>&1
    else
        ping -c 1 -W 2 "$target" > /dev/null 2>&1
    fi

    if [ $? -eq 0 ]; then
        echo -e "[  ${GREEN}OK${NC}  ]"
    else
        echo -e "[ ${RED}FAIL${NC} ]"
    fi

done < "$SERVERS_FILE"

echo -e "${YELLOW}--------------------------------------------------${NC}"
echo -e " Отчет завершен: $(date)"
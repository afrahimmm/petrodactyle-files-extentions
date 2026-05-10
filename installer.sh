#!/bin/bash

# =========================================================
# AXONHQ Multi Blueprint Installer
# Author: rdxhere.exe
# =========================================================

set -e

PTERO_PATH="/var/www/pterodactyl"
API_URL="https://blueprintext.vercel.app"

cd "$PTERO_PATH" || exit 1

# =========================
# COLORS
# =========================

RED='\033[1;31m'
DARK_RED='\033[0;31m'
LIGHT_RED='\033[38;5;196m'
WHITE='\033[1;37m'
GRAY='\033[0;37m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
CYAN='\033[1;36m'
MAGENTA='\033[1;35m'
NC='\033[0m'

# =========================
# EXIT ANIMATION
# =========================

cleanup() {
    echo ""
    echo -e "${LIGHT_RED}"
    printf "\rShutting down AXONHQ Installer"
    sleep 0.3
    printf "."
    sleep 0.3
    printf "."
    sleep 0.3
    printf "."
    sleep 0.3

    echo ""
    echo ""

cat << "EOF"

 ████████╗██╗  ██╗ █████╗ ███╗   ██╗██╗  ██╗
 ╚══██╔══╝██║  ██║██╔══██╗████╗  ██║██║ ██╔╝
    ██║   ███████║███████║██╔██╗ ██║█████╔╝ 
    ██║   ██╔══██║██╔══██║██║╚██╗██║██╔═██╗ 
    ██║   ██║  ██║██║  ██║██║ ╚████║██║  ██╗
    ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝╚═╝  ╚═╝

EOF

    echo -e "${WHITE}Thank you for using AXONHQ${NC}"
    echo -e "${GRAY}Powered by rdxhere.exe${NC}"
    echo ""
}

trap cleanup EXIT

# =========================
# SPINNER
# =========================

spinner() {
    local pid=$1
    local delay=0.08
    local spin='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏'

    while ps -p $pid > /dev/null 2>&1; do
        for i in $(seq 0 9); do
            printf "\r${LIGHT_RED}%s ${WHITE}Loading...${NC}" "${spin:$i:1}"
            sleep $delay
        done
    done

    printf "\r${GREEN}✔ Done!                     ${NC}\n"
}

# =========================
# CENTER TEXT
# =========================

center_text() {
    local termwidth
    termwidth=$(tput cols)
    local padding=$(( (termwidth - ${#1}) / 2 ))
    printf "%*s%s\n" "$padding" "" "$1"
}

# =========================
# INTRO ANIMATION
# =========================

intro_animation() {

clear

letters=("A" "X" "O" "N" "H" "Q")

for l in "${letters[@]}"; do

    clear

    echo ""
    echo ""

    echo -e "${LIGHT_RED}"

    center_text " █████╗ "
    center_text "██╔══██╗"
    center_text "███████║"
    center_text "██╔══██║"
    center_text "██║  ██║"
    center_text "╚═╝  ╚═╝"

    echo ""
    center_text "$l"

    echo -e "${NC}"

    sleep 0.25

done

clear

echo -e "${LIGHT_RED}"

cat << "EOF"

 █████╗ ██╗  ██╗ ██████╗ ███╗   ██╗██╗  ██╗ ██████╗ 
██╔══██╗╚██╗██╔╝██╔═══██╗████╗  ██║██║  ██║██╔═══██╗
███████║ ╚███╔╝ ██║   ██║██╔██╗ ██║███████║██║   ██║
██╔══██║ ██╔██╗ ██║   ██║██║╚██╗██║██╔══██║██║▄▄ ██║
██║  ██║██╔╝ ██╗╚██████╔╝██║ ╚████║██║  ██║╚██████╔╝
╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═══╝╚═╝  ╚═╝ ╚══▀▀═╝ 

EOF

echo -e "${WHITE}"
center_text "AXONHQ Multi Blueprint Installer"
center_text "Premium Blueprint Management Utility"

echo ""
echo -e "${GRAY}"
center_text "Initializing Modules..."
echo -e "${NC}"

sleep 2
}

# =========================
# HEADER
# =========================

header() {

clear

echo -e "${LIGHT_RED}"

cat << "EOF"

 █████╗ ██╗  ██╗ ██████╗ ███╗   ██╗██╗  ██╗ ██████╗ 
██╔══██╗╚██╗██╔╝██╔═══██╗████╗  ██║██║  ██║██╔═══██╗
███████║ ╚███╔╝ ██║   ██║██╔██╗ ██║███████║██║   ██║
██╔══██║ ██╔██╗ ██║   ██║██║╚██╗██║██╔══██║██║▄▄ ██║
██║  ██║██╔╝ ██╗╚██████╔╝██║ ╚████║██║  ██║╚██████╔╝
╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═══╝╚═╝  ╚═╝ ╚══▀▀═╝ 

EOF

echo -e "${WHITE}             Multi Blueprint Installer${NC}"
echo -e "${GRAY}      Install Extensions & Addons Easily${NC}"

echo ""
echo -e "${LIGHT_RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

}

# =========================
# START
# =========================

intro_animation

if [ ! -d "$PTERO_PATH" ]; then
    echo -e "${RED}Pterodactyl path not found:${NC} $PTERO_PATH"
    exit 1
fi

header

echo -e "${CYAN}Fetching blueprints from:${NC}"
echo -e "${WHITE}$API_URL${NC}"
echo ""

(
HTML=$(curl -s "$API_URL")
BLUEPRINTS=($(echo "$HTML" | grep -oE '[a-zA-Z0-9._-]+\.blueprint' | sort -u))
) &

spinner $!

if [ ${#BLUEPRINTS[@]} -eq 0 ]; then
    echo -e "${RED}No blueprint files found.${NC}"
    exit 1
fi

declare -A SELECTED

# =========================
# MENU LOOP
# =========================

while true; do

header

echo -e "${WHITE}Available Blueprints:${NC}"
echo ""

for i in "${!BLUEPRINTS[@]}"; do

    FILE="${BLUEPRINTS[$i]}"

    if [[ "${SELECTED[$i]}" == "1" ]]; then
        STATUS="${GREEN}[✔]${NC}"
    else
        STATUS="${RED}[ ]${NC}"
    fi

    printf "${WHITE}%2d.${NC} %-10b ${GRAY}%s${NC}\n" \
        "$((i+1))" "$STATUS" "$FILE"

done

echo ""
echo -e "${LIGHT_RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

echo -e "${CYAN}[ Commands ]${NC}"
echo -e "${WHITE}  [number]${NC} Toggle Blueprint"
echo -e "${WHITE}  a${NC}        Select All"
echo -e "${WHITE}  n${NC}        Deselect All"
echo -e "${WHITE}  r${NC}        Refresh List"
echo -e "${WHITE}  i${NC}        Install Selected"
echo -e "${WHITE}  q${NC}        Quit Installer"

echo ""
read -rp "$(echo -e ${LIGHT_RED}"AXONHQ > "${NC})" INPUT

case "$INPUT" in

    q)
        exit 0
        ;;

    a)
        for i in "${!BLUEPRINTS[@]}"; do
            SELECTED[$i]=1
        done
        ;;

    n)
        for i in "${!BLUEPRINTS[@]}"; do
            SELECTED[$i]=0
        done
        ;;

    r)

        echo ""
        echo -e "${CYAN}Refreshing blueprint list...${NC}"

        (
        HTML=$(curl -s "$API_URL")
        BLUEPRINTS=($(echo "$HTML" | grep -oE '[a-zA-Z0-9._-]+\.blueprint' | sort -u))
        ) &

        spinner $!
        ;;

    i)
        break
        ;;

    *)
        if [[ "$INPUT" =~ ^[0-9]+$ ]]; then

            INDEX=$((INPUT-1))

            if [[ -n "${BLUEPRINTS[$INDEX]}" ]]; then

                if [[ "${SELECTED[$INDEX]}" == "1" ]]; then
                    SELECTED[$INDEX]=0
                else
                    SELECTED[$INDEX]=1
                fi

            fi

        fi
        ;;
esac

done

# =========================
# DOWNLOAD FILES
# =========================

INSTALL_LIST=()

header

echo -e "${CYAN}Downloading Selected Blueprints...${NC}"
echo ""

for i in "${!BLUEPRINTS[@]}"; do

    if [[ "${SELECTED[$i]}" == "1" ]]; then

        FILE="${BLUEPRINTS[$i]}"
        URL="${API_URL}/${FILE}"

        echo -e "${YELLOW}➜ Fetching:${NC} $FILE"

        (
        curl -sL "$URL" -o "${PTERO_PATH}/${FILE}"
        ) &

        spinner $!

        INSTALL_LIST+=("${PTERO_PATH}/${FILE}")

    fi

done

if [ ${#INSTALL_LIST[@]} -eq 0 ]; then
    echo -e "${RED}No blueprints selected.${NC}"
    exit 1
fi

# =========================
# INSTALLATION
# =========================

header

echo -e "${GREEN}Starting Installation Process...${NC}"
echo ""

CMD=("blueprint" "-install")

for item in "${INSTALL_LIST[@]}"; do
    CMD+=("$item")
done

echo -e "${CYAN}Executing:${NC}"
echo ""
echo -e "${WHITE}${CMD[*]}${NC}"
echo ""

"${CMD[@]}"

echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✔ All selected blueprints installed successfully.${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

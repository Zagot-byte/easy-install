#!/bin/bash

set -e

# -------- COLORS --------
RED="\e[38;5;196m"
DARK_RED="\e[38;5;124m"
GREY="\e[38;5;245m"
LIGHT_GREY="\e[38;5;250m"
RESET="\e[0m"

# -------- CENTER FUNCTION --------
center() {
    local term_width
    term_width=$(tput cols)
    while IFS= read -r line; do
        printf "%*s\n" $(( (${#line} + term_width) / 2 )) "$line"
    done <<< "$1"
}

# -------- ASCII BANNER --------
BANNER=$(cat << "EOF"

  ___           _        _ _           
 |_ _|_ __  ___| |_ __ _| | | ___ _ __ 
  | || '_ \/ __| __/ _` | | |/ _ \ '__|
  | || | | \__ \ || (_| | | |  __/ |   
 |___|_| |_|___/\__\__,_|_|_|\___|_|   

EOF
)

clear
echo -e "${RED}"
center "$BANNER"
echo -e "${RESET}"

echo -e "${GREY}"
echo "=============================================="
echo -e "${LIGHT_GREY}        Modular Arch Profile Installer       "
echo -e "${GREY}=============================================="
echo -e "${RESET}"

# -------- FIND PACKAGE FILES --------
FILES=(*.txt)

if [ ${#FILES[@]} -eq 0 ] || [ ! -f "${FILES[0]}" ]; then
    echo -e "${RED}No .txt package lists found in current directory.${RESET}"
    exit 1
fi

REPO_PKGS=()
AUR_PKGS=()

# -------- DETECT PACKAGES --------
detect_packages() {
    local file="$1"

    while read -r pkg; do
        [[ -z "$pkg" ]] && continue
        [[ "$pkg" =~ ^# ]] && continue

        if pacman -Si "$pkg" &>/dev/null; then
            REPO_PKGS+=("$pkg")
        else
            AUR_PKGS+=("$pkg")
        fi
    done < "$file"
}

# -------- ASK FUNCTION (fixed) --------
ask() {
    read -p "$(echo -e "${DARK_RED}$1${RESET} (y/n): ")" choice
    [[ "$choice" =~ ^[Yy]$ ]]
}

# -------- LIST AVAILABLE GROUPS --------
echo ""
echo -e "${GREY}Available package groups:${RESET}"
for file in "${FILES[@]}"; do
    echo -e "  ${LIGHT_GREY}• $file${RESET}"
done

echo ""
echo -e "${LIGHT_GREY}1) Install All"
echo "2) Select Individually${RESET}"
echo ""

read -p "Choose option (1/2): " option

# -------- PROCESS FILES --------
if [[ "$option" == "1" ]]; then
    for file in "${FILES[@]}"; do
        detect_packages "$file"
    done
else
    for file in "${FILES[@]}"; do
        if ask "Install $file?"; then
            detect_packages "$file"
        fi
    done
fi

# -------- SUMMARY --------
echo ""
echo -e "${GREY}=========== SUMMARY ===========${RESET}"
echo -e "${RED}Repo packages:${RESET}"
printf '%s\n' "${REPO_PKGS[@]}"
echo ""
echo -e "${RED}AUR packages:${RESET}"
printf '%s\n' "${AUR_PKGS[@]}"
echo ""

# -------- OPTIONAL FULL UPGRADE --------
if ask "Run full system upgrade first?"; then
    sudo pacman -Syu
fi

# -------- INSTALL --------
if ask "Proceed with installation?"; then

    if [ ${#REPO_PKGS[@]} -gt 0 ]; then
        echo -e "${GREY}Installing repo packages...${RESET}"
        sudo pacman -S --needed "${REPO_PKGS[@]}"
    fi

    if [ ${#AUR_PKGS[@]} -gt 0 ]; then
        if command -v yay &>/dev/null; then
            echo -e "${GREY}Installing AUR packages with yay...${RESET}"
            yay -S --needed "${AUR_PKGS[@]}"
        elif command -v paru &>/dev/null; then
            echo -e "${GREY}Installing AUR packages with paru...${RESET}"
            paru -S --needed "${AUR_PKGS[@]}"
        else
            echo -e "${RED}No AUR helper found. Install yay or paru first.${RESET}"
        fi
    fi

fi

echo ""
echo -e "${RED}✔ Installation complete.${RESET}"

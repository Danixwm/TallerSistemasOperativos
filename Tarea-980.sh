#!/usr/bin/env bash
# =================================================================
# TUBERIA MAESTRA v15 - Juego didactico de tuberias de Unix
# =================================================================
set -uo pipefail

UTF8=1

if (( $(tput colors 2>/dev/null || echo 8) >= 256 )); then
    RESET=$'\033[0m'; BOLD=$'\033[1m'; DIM=$'\033[2m'
    RED=$'\033[38;5;203m'; GREEN=$'\033[38;5;118m'
    YELLOW=$'\033[38;5;220m'; BLUE=$'\033[38;5;75m'
    MAGENTA=$'\033[38;5;213m'; CYAN=$'\033[38;5;81m'
    WHITE=$'\033[38;5;255m'; ORANGE=$'\033[38;5;214m'
    PINK=$'\033[38;5;207m'; LIME=$'\033[38;5;154m'
    GOLD=$'\033[38;5;220m'; SILVER=$'\033[38;5;250m'
else
    RESET=$'\033[0m'; BOLD=$'\033[1m'; DIM=$'\033[2m'
    RED=$'\033[31m'; GREEN=$'\033[32m'; YELLOW=$'\033[33m'
    BLUE=$'\033[34m'; MAGENTA=$'\033[35m'; CYAN=$'\033[36m'
    WHITE=$'\033[37m'; ORANGE=$'\033[33m'; PINK=$'\033[35m'
    LIME=$'\033[32m'; GOLD=$'\033[33m'; SILVER=$'\033[37m'
fi

# =================================================================
# ARTES
# =================================================================

ART_INTRO='⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⡤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⢀⣤⡶⠁⣠⣴⣾⠟⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢀⣴⣿⣿⣴⣿⠿⠋⣁⣀⣀⣀⣀⣀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⣰⣿⣿⣿⣿⣿⣷⣾⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣄⡀⠀⠀⠀⠀⠀⠀⠀
⠀⣠⣾⣿⡿⠟⠋⠉⠀⣀⣀⣀⣨⣭⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣤⣤⣤⣤⣴⠂
⠈⠉⠁⠀⠀⣀⣴⣾⣿⣿⡿⠟⠛⠉⠉⠉⠉⠉⠛⠻⠿⠿⠿⠿⠿⠿⠟⠋⠁⠀
⠀⠀⠀⢀⣴⣿⣿⣿⡿⠁⠀⢀⣀⣤⣤⣤⣤⣀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⣾⣿⣿⣿⡿⠁⢀⣴⣿⠋⠉⠉⠉⠉⠛⣿⣿⣶⣤⣤⣤⣤⣶⠖⠀⠀⠀
⠀⠀⢸⣿⣿⣿⣿⡇⢀⣿⣿⣇⠀⠀⠀⠀⠀⠀⠘⣿⣿⣿⣿⣿⡿⠃⠀⠀⠀⠀
⠀⠀⠸⣿⣿⣿⣿⡇⠈⢿⣿⣿⠇⠀⠀⠀⠀⠀⢠⣿⣿⣿⠟⠋⠀⠀⠀⠀⠀⠀
⠀⠀⠀⢿⣿⣿⣿⣷⡀⠀⠉⠉⠀⠀⠀⠀⠀⢀⣾⣿⣿⡏⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠙⢿⣿⣿⣷⣄⡀⠀⠀⠀⠀⣀⣴⣿⣿⣿⣋⣠⡤⠄⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠈⠙⠛⠛⠿⠿⠿⠿⠿⠿⠟⠛⠛⠛⠉⠁'

ART_MENU='⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⡀⠀⠀⠀⠀⠀⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⡿⠇⠀⠀⠀⠀⢻⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡇⠀⠀⠀⠀⡸⣞⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠃⠀⠀⠀⢀⣧⢿⣽⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢴⣿⠆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⣼⣞⡿⣞⡅⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠓⢤⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⠀⠀⠀⣰⣟⢾⣽⢫⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣠⢤⣶⡻⣞⣿⣺⢯⣽⣳⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢠⣄⡀⠀⠀⠀⠀⠙⢦⡀⠀⠀⠀⠀⣀⣠⣤⣿⣽⣻⢾⣽⣷⣾⣽⣻⣞⣷⣳⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠈⢻⣿⣶⣄⡀⠀⠀⠀⣉⣲⣴⢶⣞⡿⣽⣞⡷⣯⢿⡽⣞⣿⠟⠋⠁⠉⠈⠳⣟⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⣿⣿⣿⣿⢶⣾⣿⡽⣯⣟⡾⣽⡷⣯⣟⡽⡾⣽⡯⠁⠀⠀⠀⠀⠀⠀⢮⣭⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⢞⣿⣿⢯⡿⣿⣯⣟⣷⣯⢿⣳⣟⡷⣽⣼⣻⣽⠀⠀⠀⠀⠀⠀⠀⢀⣼⡯⡗⠋⠤⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢾⣿⣿⣯⣽⣾⣿⣾⣗⡿⣯⡷⣯⣟⡷⣞⣼⣿⣀⠀⠀⠀⠀⢀⣠⡿⣏⡗⠈⠐⠈⠅⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣼⠛⠏⠉⠉⠽⢟⢿⣿⣿⣿⣿⣷⣻⢾⡽⣞⡷⠄⡹⣶⢿⣻⢿⣻⡽⢯⣼⢦⠶⠁⠈⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⣯⠇⠀⠀⠀⠀⠀⠁⣽⣿⣿⣿⣷⣯⣿⣽⣛⡦⠀⠀⢩⣿⣹⢯⣷⢻⣟⠺⢣⡖⣘⠤⠓⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢈⣿⡃⠁⠀⠀⠀⢀⣤⣾⣟⢿⣻⣿⣿⣟⡾⣽⡳⠄⠎⢳⣯⢯⣟⡾⢯⣞⣯⣓⠉⢀⠀⠀⡄⢢⡀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⣷⣷⣶⣳⣶⣺⣿⣿⣳⢯⣟⣿⣿⣳⢯⠛⠅⠃⠀⠀⣴⣿⡿⣬⢶⠾⠙⣊⣥⠾⡒⠊⢁⢠⠣⣌⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢺⡽⣾⡽⣯⣟⣿⡿⣯⣿⣿⣾⢿⣿⠳⢏⣈⢠⠀⠀⣰⢿⡿⣽⣉⡶⠌⠋⠉⣀⡀⠁⠀⠀⠀⣘⡐⣂⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣽⣳⣟⣳⣟⣾⣽⣿⣿⣿⣿⣿⣦⣜⡻⡽⠆⠧⣴⡟⣯⢟⡳⣭⠲⠄⠐⠀⠀⠀⠈⠁⠉⠑⢊⡕⢃⠄⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠹⣿⣾⣿⣯⣿⣾⣿⣿⣿⣿⣿⣿⣿⣿⣾⢧⠀⠹⠾⡵⡞⡽⢢⣃⠐⠀⠀⠄⡐⠀⠀⠀⡘⢦⠘⣌⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠹⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢯⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⠒⡈⠀⡀⠄⡑⠢⣉⠴⣈⣆
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢯⣏⡴⣶⣵⣢⢤⢠⡀⡄⢠⠐⡰⢌⡱⠀⡁⡀⠆⡥⠆⡥⣛⡽⣾
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠔⠉⠀⠀⢽⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣼⣻⢷⣯⡽⣞⣷⣻⡼⣡⢋⡔⠣⠜⡐⢐⠠⡓⣤⣙⣲⣽⣻⢷
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡿⣽⣞⣷⣻⡴⣣⢜⡱⣊⡕⣊⠠⡙⡰⣭⢷⣯⣿⢿'

ART_DRAGON_FULL='⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣤⡴⠒⠁
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣴⣶⣿⣿⠟⠁⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣤⣶⣿⣿⣿⣿⣿⠋⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣤⣾⣿⣿⣿⣿⣿⣿⣿⡟⠁⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⠀⠀⠀⠀⠀⠀⠀⣀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠟⣛⣻⣤⣤⣶⠶⠚⠋⠉⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⢠⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⢛⣋⣭⣴⣶⣿⣿⣿⣿⠿⠋⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⠀⢠⡿⠀⠀⣀⡤⠀⠀⢀⣀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣾⣿⣿⣿⣿⣿⣿⣿⡿⠟⣋⣥⣴⣾⣿⣿⣿⣿⣿⣿⣿⡟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣠⣾⢃⣴⡿⠁⣠⣾⣯⣤⣴⣾⣿⣋⡁⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⣿⣿⣿⣿⠿⢋⣡⣴⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⣴⣟⣵⣿⢏⣴⣿⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠷⠦⣄⠀⠀⠀⢻⣿⣿⣿⡿⠋⣡⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⣸⣯⣾⣿⢧⣻⣿⡞⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣄⡀⠀⠀⠀⠈⢿⣿⠋⢠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⢀⣴⣿⢿⣿⣿⣿⣿⣝⣺⠟⠋⠉⠈⠉⠻⣿⣿⣿⣿⣿⣿⣿⢿⣆⠀⠀⠀⠘⣯⠀⢉⣉⣭⣭⣭⣭⣭⣙⣛⣛⠻⠿⣿⣿⣿⣿⣿⣷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⢻⣿⣤⣾⡿⣿⣿⣿⡿⠷⠖⠂⠀⠀⠀⠀⢹⣿⣿⣿⣿⣿⣿⡂⠘⠇⠀⠀⠀⣿⣆⠸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣶⣭⣟⣻⢿⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⣴⣠⣴⣿⣿⠿⣿⣧⣿⣿⠟⠛⠓⠀⠀⠀⠀⠀⠀⣸⣽⣿⣿⣿⣿⣿⣇⠀⠀⠀⠀⣸⣿⣿⡄⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠿⠛⠛⠛⠚⠳⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⢿⣧⣿⡿⠅⣼⠏⣿⡟⠁⠀⠀⠀⠀⠀⠀⠀⢀⣚⠿⣷⣿⣿⣿⣿⠻⣿⠀⠀⠀⣰⣿⣿⣿⠇⢸⣿⣿⣿⣿⣿⣿⣿⣿⠟⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠈⠿⠑⠬⠴⣃⣴⣿⠀⠀⠀⠀⠀⠀⠀⢀⠺⣿⡿⣱⣿⣿⣿⣿⠃⠠⠃⠀⢀⣼⣿⣿⣿⠏⢀⣾⣿⣿⣿⣿⣿⣿⣿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠈⠙⠛⠋⠉⠀⠀⠀⠀⠀⣴⣿⣿⡗⣼⣿⣿⣿⣿⣿⡀⠀⢀⣴⣿⣿⠿⢛⠅⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣦⣭⣽⢸⣿⣿⣿⣿⣯⠘⠇⠠⢛⣩⣭⣶⢞⣥⣾⣿⣿⣿⣿⣿⣿⣿⣿⠟⠛⠓⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠿⢿⣿⡏⣿⣿⣿⣿⣿⣿⣷⣖⣴⣿⣿⢟⣵⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣹⣷⣶⣶⣶⡶⠤⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⣿⣶⣾⣧⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣤⣤⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠿⠿⢟⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣯⡉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⠀⠀⠈⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⣿⡿⣿⠿⢟⣛⣛⣻⣿⣿⣿⣿⣿⣿⣿⣶⣤⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣶⠿⣦⡉⣿⠀⠀⠀⠻⣛⣵⣿⣧⢿⣿⣿⣿⣿⣿⡿⣿⣿⣿⣿⣿⡿⠼⠋⠈⠀⣤⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⡀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⡴⢻⣿⣿⣿⣿⣷⣄⣀⡀⠀⢙⡻⢿⣎⢻⣿⣿⣿⣿⢹⣿⢻⡿⠃⠋⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⡟⠀⠀⠈⣹⡿⠿⢿⣿⣿⣿⣿⣷⡮⠁⠙⢿⣿⣿⡌⠉⠀⠀⠀⠀⠀⠀⢀⠀⠈⠿⣿⣿⣿⣿⣿⡿⠿⣿⠿⢿⣿⣿⣿⣿⣿⣇⠙⠆⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠈⠲⠞⠏⠀⠀⠀⠀⠉⠛⠛⢿⠁⠀⣰⣿⣿⣿⡿⠦⠄⠀⠀⠀⢠⣞⣿⣦⣄⡀⠈⠛⠻⢿⣿⣷⡀⠀⠈⢿⣿⣿⣿⣿⣿⣿⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣄⠀⠀⠀⠀⣡⣾⣿⡿⠟⠛⠓⠀⠀⠀⠀⣠⣟⢩⣿⢿⣿⣿⣿⣷⣶⣶⣿⣿⣧⠀⠀⠸⣿⣿⣿⣿⣿⣿⢿⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣋⣙⣿⣶⣶⣿⣿⠟⠉⠀⠀⠀⠀⣀⣴⣾⣿⣷⣇⡿⣇⣾⣻⣧⣀⠀⠈⠉⠛⠿⣿⣧⡀⠀⣿⣿⣿⣿⣿⣿⠀⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⡟⢩⣽⠿⠛⠛⠛⢻⣄⠀⠀⠀⣠⣾⣿⣿⡿⠟⠛⠉⠁⠉⠚⠾⣿⣿⣧⡀⠀⠀⠀⠀⡿⠁⠀⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠂⠸⣇⠀⠀⠀⠀⣰⠏⠀⠀⣴⣿⣿⡿⠋⠀⠀⠀⠀⣀⡀⠀⠀⠈⢿⣿⣷⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⣿⠁⠀⠀⠀⢠⡾⠁⠀⠀⠀⠀⠘⣿⣿⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⣿⣿⣟⠀⠀⠀⠀⢿⣇⠀⠀⠀⠀⠀⣸⣿⡟⠀⠀⠀⠀⢀⣾⣿⣿⣿⣿⡿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⠀⠀⠀⠀⠘⢿⣶⣤⣤⣤⣾⣿⠟⠁⠀⠀⠀⣠⣿⣿⣿⣿⣿⡿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⣿⣧⡀⠀⠀⠀⠀⠈⠙⠛⠋⠉⠀⠀⠀⢀⣤⣾⣿⣿⣿⣿⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢿⣿⣿⣿⣦⣄⣀⠀⠀⠀⠀⠀⣀⣠⣤⣾⣿⣿⣿⣿⣿⡿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠟⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠻⠿⢿⣿⣿⣿⣿⡿⠿⠿⠛⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀'

ART_WARNING_BANNER=' ██╗    ██╗ █████╗ ██████╗ ███╗   ██╗██╗███╗   ██╗ ██████╗
 ██║    ██║██╔══██╗██╔══██╗████╗  ██║██║████╗  ██║██╔════╝
 ██║ █╗ ██║███████║██████╔╝██╔██╗ ██║██║██╔██╗ ██║██║  ███╗
 ██║███╗██║██╔══██║██╔══██╗██║╚██╗██║██║██║╚██╗██║██║   ██║
 ╚███╔███╔╝██║  ██║██║  ██║██║ ╚████║██║██║ ╚████║╚██████╔╝
  ╚══╝╚══╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝╚═╝╚═╝  ╚═══╝ ╚═════╝ '

ART_DEFEAT_STAMP='  ██████╗ ███████╗██████╗ ██████╗  ██████╗ ████████╗ █████╗ ██████╗  ██████╗
  ██╔══██╗██╔════╝██╔══██╗██╔══██╗██╔═══██╗╚══██╔══╝██╔══██╗██╔══██╗██╔═══██╗
  ██║  ██║█████╗  ██████╔╝██████╔╝██║   ██║   ██║   ███████║██║  ██║██║   ██║
  ██║  ██║██╔══╝  ██╔══██╗██╔══██╗██║   ██║   ██║   ██╔══██║██║  ██║██║   ██║
  ██████╔╝███████╗██║  ██║██║  ██║╚██████╔╝   ██║   ██║  ██║██████╔╝╚██████╔╝
  ╚═════╝ ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝    ╚═╝   ╚═╝  ╚═╝╚═════╝  ╚═════╝ '

ART_FAIRY='⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣠⣤⣤⣤⣀⣀⡀⠀⠀⠀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⢄⢀⠀⡀⣠⣴⣾⣿⠿⠟⠛⠛⠛⠿⠿⠿⠽⠿⠿⠿⠿⠿⢶⣦⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⡿⡵⣯⣾⣿⣿⠟⠉⢀⣤⠶⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠿⣷⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣿⢫⣮⢿⣿⡿⠛⠁⠠⠔⢋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠀⠈⠻⣷⣦⠠⣃⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣾⢟⣵⡿⢻⡿⠋⠀⠀⣠⢴⡾⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⠀⠈⢻⣷⣏⢫⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣿⣿⢸⣿⣠⠋⠀⡠⣪⢞⡵⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⣿⣧⡻⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡟⡙⢾⣿⣸⡟⠁⠀⢠⠞⠁⠋⠀⠀⡴⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣷⡹⣷⡄⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠁⡇⢸⣿⠋⠀⢀⡶⠃⠀⠀⢠⠃⠜⠁⠀⣀⠀⠀⠀⠀⢀⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠨⣿⠏⣿⣇⡀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡏⠀⡄⡼⠁⠀⢀⣾⠁⠀⠀⠀⡜⡸⠀⠀⣰⢻⠀⠀⠀⠀⢸⠉⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣆⠀⠀⠀⠀⠀⢿⢸⣿⢻⢱⡄⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⠁⢀⡟⠀⢠⢃⣾⠇⠀⠀⠀⢰⠁⠀⠀⣰⢃⢸⡄⡄⠀⠀⢸⢀⠘⢧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⡄⢸⠀⠀⠀⢸⣾⠃⠈⠈⡇⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡎⢠⠞⠀⡰⠃⣼⠏⠀⠀⠀⠀⡜⠀⠀⢰⠃⠉⠸⡇⣧⠀⠀⢸⠈⢦⠘⢷⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⢱⡀⠁⠀⠀⢸⡿⠀⠀⠀⡇⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣵⠃⠀⢰⠁⣼⠏⠀⠀⠀⠀⢀⠇⠀⢠⠟⠒⠒⠴⣷⣿⡀⠀⢸⠂⠀⠱⣄⠻⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⢧⠀⠀⠀⠈⠀⠀⠀⠀⠣⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⣠⡾⢋⠀⢀⠇⣸⠏⠀⠀⠀⠀⠀⡸⠄⢀⠎⠀⠀⠀⠀⠸⣇⢣⠀⢸⡄⠀⠀⠈⡴⠞⣆⠀⠀⠀⠀⠀⠀⠀⠀⠘⡆⠀⠀⠀⠀⠀⠀⠀⢰⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⢀⡾⢟⡇⡘⠃⡜⣼⣯⠀⠀⠀⠀⠀⠀⡇⢀⡞⠀⠀⠀⠀⠀⠀⢻⠈⢧⠸⡇⠀⠀⠀⠀⠀⠙⢆⠀⠀⠀⠀⠀⠀⠀⠀⢹⡀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠐⠉⠀⡸⠀⠃⢰⣻⣯⠇⠀⠀⠀⠀⠀⢸⢁⣾⣤⣀⠀⠀⠀⠀⠀⠀⠀⠈⢷⡇⠀⠀⠀⠀⠀⠀⠈⠧⡀⠀⢠⠀⠀⠀⠀⠀⢧⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⢀⣷⢣⠎⠀⠀⠀⠀⠀⠀⢹⡞⠀⠉⠛⠿⣶⣬⡒⠄⠀⠀⠀⠈⠋⠀⠀⠀⣀⡀⠀⣀⣀⣼⣦⡀⢇⠀⠀⠀⠀⠸⣧⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⢀⠀⠀⣼⣯⠋⠀⠀⠀⠀⠀⠀⠀⢸⡇⢰⠿⠿⠿⠟⠛⠛⠃⠀⠀⠀⠀⠀⠀⠀⣯⣴⣾⡿⠛⠛⠉⠉⠳⡞⡆⠀⢀⣀⢰⠻⣆⠀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⣿⠋⠀⠀⠀⠀⠀⠀⠀⠀⣸⣷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠙⠛⠿⢷⣶⠀⡼⠀⠹⣀⣺⠈⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⡏⠀⠜⠁⠀⠀⢠⢶⠢⠀⠀⠀⠀⣿⠉⢣⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⢧⣄⣴⠋⠀⡶⠁⠙⡄⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⢠⠇⠀⠀⠀⠀⠀⡞⠀⠀⢻⠀⠀⠀⢿⣦⡀⢣⡀⠀⠀⠀⠀⠀⣤⠤⠤⢄⣀⣀⡀⠀⠀⠀⠀⠀⢀⢾⠟⢮⡣⠀⠀⡇⠀⠀⡇⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⡏⠀⠀⢸⠀⠀⣠⠼⣾⡳⣦⣥⣄⣀⣀⣀⡈⠷⡀⠀⠀⣠⠌⠀⠀⠀⠀⣀⡴⣏⠀⠀⠈⢿⠀⠈⡇⠀⠀⡇⠀⠀⠀⠀⠀⠀⢰⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⡞⠀⠀⠀⠀⠀⠀⡇⠀⠀⣸⣠⠏⠁⠀⠀⡽⠋⠉⢻⣿⣿⣿⣿⡇⠈⠉⠉⠀⠀⠀⣠⠶⠾⠧⠄⠳⡄⠀⠀⠈⣿⡿⠀⠀⣿⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⣰⣣⠤⠎⠉⠵⠋⠳⠀⠀⣿⠁⠀⠀⢠⡾⠏⠀⠀⠀⠀⠘⠀⣷⢄⠑⠦⠤⠒⢂⣩⡮⡞⠀⠀⠀⠀⢠⣷⡄⠀⠀⠈⢿⠀⠀⠈⠃⠐⠉⠙⢦⠤⣕⠾⡄⠀⠀⠀⠀
⠀⠀⠀⠀⢰⢹⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⠃⠀⠀⠀⣰⢞⠇⠀⠘⠀⠙⣢⣠⠖⠉⠈⠀⠀⠈⢢⣀⠀⠰⠃⠉⠿⢧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠎⡇⠀⠀⠀⠀
⠀⠀⠀⢀⣾⣄⢧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣝⠢⡌⠀⠀⢸⣿⡆⠀⠀⠀⠀⢀⡨⠶⢀⡀⠀⣠⢦⡀⣸⣿⠀⠀⠀⣠⢞⢨⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠞⡼⢱⠀⠀⠀⠀
⠀⠀⠀⣼⣿⣾⣷⣍⠲⢄⡀⠀⠀⠀⠀⠀⢀⣾⣿⡷⣌⢢⡀⣾⠛⣿⡀⠀⠀⣠⡏⠀⠀⠀⢱⣘⢧⣠⢿⡏⢻⡧⢠⠟⡵⢌⠀⠀⠀⠀⠀⠀⠀⠀⣀⡤⢞⣡⣾⣾⣌⣆⠀⠀⠀
⠀⠀⢰⣿⣿⣿⣿⣿⣿⣶⣬⡑⠲⢤⣀⣠⣾⣿⣿⠃⠈⢢⢻⡇⠀⠙⠷⠞⠋⠉⢷⠀⠀⢠⡋⠛⠻⠻⠟⠁⠈⣻⢇⠞⠁⣹⣿⣶⣶⣄⣀⠤⠖⣋⣥⣶⣿⣿⣿⣿⣿⣼⡄⠀⠀
⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣬⣌⣉⠙⠛⠓⠒⠚⣠⠏⠀⠀⠀⠀⠀⠀⢸⠀⠀⢸⡀⠀⠀⠀⠀⠀⠀⢿⡘⠒⠒⠚⠛⠋⣉⣨⣤⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⠀⠀
⢀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣭⣽⠿⣹⠁⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠸⡇⠀⠀⠀⠀⠀⠀⠀⠸⣿⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢧⠀
⢾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠋⡴⡏⠀⠀⠀⠀⠀⠀⠀⠀⡟⠀⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠈⣿⡄⠙⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣯⢇
⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠋⢠⢰⣿⠁⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⡇⠀⢠⣀⣀⣀⣀⣦⠀⢹⣧⠀⠈⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣮
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠏⠀⠀⠘⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⡇⠀⠀⠉⠉⠉⠉⠁⠀⠀⢿⣶⠀⠀⠈⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠁⠀⠀⠀⢰⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⠈⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿'

# --- TRANSICION (tu arte final, reemplaza las estrellas) ---
ART_TRANSITION='⠀⠠⢄⢠⢲⣒⠧⡐⢄⢢⠰⢠⠄⡀⠰⢢⠔⡢⠔⡢⢄⠀⠆⡴⡰⢠⠤⡀⠐⠹⢶⣒⢖⢢⢖⡰⢂⠦⡤⡀⠠⡀⠀⠲⢒⡔⣢⠔⡰⢠⠄⢢⡐⢠⢂⡔⢠⠄⡄⠂⡄⠠⢀⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⢈⠱⡌⢢⢯⡝⢢⡉⢦⡑⢎⡡⢎⡐⠈⣇⢮⢱⡹⣰⣉⠦⠘⢰⢻⣦⠳⣱⠀⢀⠈⢻⣿⣔⡧⣽⢩⣎⡵⣩⡤⠐⢆⠀⠈⠑⠃⠞⢱⠣⡝⡴⣈⠇⢦⡘⢆⠎⡔⡡⢂⠅⠢⢌⠠⢁⠈⠄⠂⠁⠠⠀⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⢠⠣⡜⢣⡛⡌⠧⣜⡡⢚⠥⣚⠤⣊⠄⢺⣬⠳⡼⣱⢎⡼⡀⠀⠑⣾⣧⡳⣍⠀⠣⢄⠘⢿⣾⣵⣻⣜⣷⣣⢿⡵⡈⢧⡀⠃⠜⣠⢂⢄⡉⠐⠹⣌⠧⣘⡍⡜⢢⡱⠌⣌⠑⡠⠒⡈⠄⢂⠡⠈⠄⡐⠀⡈⠀⠁⠀⠀⠀⠀⠀⠀⠀
⢄⡳⡜⢧⡽⣖⡳⣬⢳⡝⣮⣜⡱⢆⠢⢹⣎⡿⡵⢯⣞⡵⡃⢈⣆⠐⢿⣽⡚⣥⠘⣦⡁⠈⢻⣯⣿⢾⣭⣟⣯⢿⣵⡈⢷⡄⢡⠂⡄⠈⠘⠕⣆⣀⠘⠐⠌⡐⠃⠤⠑⡠⠊⠄⡑⠠⠈⠄⠂⢁⠠⠀⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀
⣌⡳⣝⢧⣿⣻⣷⣭⢗⣻⢶⣭⢳⣍⢎⠰⣿⣻⡟⣿⢯⣷⡁⢠⢿⣧⡈⢳⣿⡳⠆⢹⣿⣅⡂⢹⣿⢿⣾⣟⣾⡿⣾⣷⠘⣿⡄⠳⣌⢆⠀⠀⠀⠈⠳⣦⡀⠀⠈⠀⠀⠀⠐⠀⠀⠀⠁⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⢢⣟⣼⢻⣷⣿⣷⡿⣿⣽⣳⣯⢷⣎⡎⡄⣿⣷⣿⢿⣻⢾⠁⣸⠘⣿⣷⡄⠻⣧⡟⠀⣿⣿⣦⡀⠙⣿⣿⡾⣿⣽⣿⣽⣆⢸⣿⡄⠹⣞⡕⡀⠀⠀⠀⠀⠙⢦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⣹⢾⡽⣻⣿⣾⡿⣿⣷⣻⣷⢯⣿⢶⡹⠄⣿⣿⢾⣿⢿⣻⠀⣷⡂⣿⣿⣿⠄⠹⣿⣃⠈⣉⣉⣉⣀⠙⣷⣿⢿⣽⣾⣟⣿⡀⢿⣷⡀⠛⣿⣮⣆⠀⠀⠀⠀⠀⠙⢦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⢫⣿⣽⣻⣷⡿⣿⣿⡿⣽⡿⣿⣾⢯⡟⡆⣹⣿⡿⣯⣿⡏⢘⡮⠓⠉⣁⣤⣴⣆⠹⣷⠈⣿⣿⣿⣿⡄⠙⣿⣿⢯⣿⣾⢿⣇⢸⣿⣷⠀⠱⢾⣻⣧⡀⠀⠀⠀⠀⠀⠳⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⢸⣷⡿⣽⣾⢿⣿⣷⣿⢿⣻⣿⢾⡿⣝⠦⢹⣿⣟⣿⣷⠁⢁⣤⣶⣿⣿⣿⣿⣿⣧⠸⡆⢻⣿⣿⣿⣯⣃⠸⣿⡿⣯⣿⡿⣿⠀⣿⣿⡆⠀⠈⠳⣟⣷⡄⠀⠀⠀⠀⠀⠈⢣⡀⠀⠀⠀⢀⠀⠀⠀⠀⡈⠐⠀⠂⠀⠀⠀⠀⠀⠀⠀
⡇⢿⣟⣿⣽⡿⣷⣿⣯⣿⣿⣽⣿⣻⡽⢎⢸⣿⣿⣽⡞⢰⣟⣿⣿⣿⣿⣿⣿⣿⣿⣧⠀⠘⣿⠻⣿⡟⢁⣆⠹⣿⣟⣷⣿⢿⡇⣿⢿⣿⠀⠀⠀⠙⢯⣿⣆⠀⠀⠂⠀⠀⠀⠱⡀⠀⠀⠀⠀⠀⠀⠀⠄⡀⢀⠀⠀⠀⠀⠀⠀⠀⠀
⣿⡸⣿⣏⣿⣹⣿⣷⣿⢿⣾⡿⣾⣿⣹⠇⣸⣿⣷⣿⠁⣾⣿⣿⣿⣿⣿⡿⣁⣿⣿⡿⠇⠀⠀⠀⠀⠀⠉⠏⠀⢹⣿⣏⣿⣿⡇⢹⣿⣿⡇⠀⠀⠀⠀⢿⣹⣇⠀⠀⠀⠆⠀⠀⢱⠀⠀⠀⠀⢀⠀⠰⠆⡀⠀⠀⠀⠀⠰⠀⠀⠀⠀
⢿⣧⢻⣿⣽⣿⣳⣿⣯⣿⣯⣿⣟⣷⣯⠃⣿⣿⣽⡏⣰⣿⣿⣿⣿⡿⢋⣴⡿⠛⠁⣠⣤⠤⠶⠾⠶⣶⣦⣄⠈⠈⣿⣯⣿⣾⡇⢸⣿⣟⣧⠘⣁⠀⠀⠀⠙⣿⣆⠀⠄⠀⠀⠄⠀⢡⠀⠀⠴⠀⠠⠘⡐⡆⠘⠄⡀⠀⠄⠐⠀⠀⠀
⡞⣿⡎⢿⣾⣻⣽⣷⡿⣽⣾⣯⣿⣻⡼⠃⣿⣟⡾⢠⣿⣿⣿⣿⠟⣱⡿⠋⠀⣠⡾⠋⠀⠀⢀⠀⠀⠀⠉⠻⣷⣄⠸⣿⡷⣿⣇⢸⣿⡿⣿⡄⢯⢄⣀⠀⠀⠈⢻⣦⠀⠀⠁⠀⠀⠀⢂⠀⠂⠀⠀⠄⡑⡀⠀⠁⠒⠀⠊⢐⠀⠀⠀
⣷⡘⣿⡜⣿⣻⣽⣾⢿⣟⣷⣿⣳⡿⣍⢣⣿⡿⢀⣿⣿⣿⣿⣿⣾⡟⠱⠀⣴⡽⠁⠀⠀⠆⣐⣬⣐⠀⠀⠀⠙⣿⡆⢻⣟⣿⡇⢸⣿⣿⢿⡇⠈⠀⣿⣿⡄⠀⠀⠙⣷⡀⠈⠀⠀⠀⠈⢀⣀⠀⠀⢠⠐⠃⠚⠀⠀⠀⠔⢈⠀⠀⠒
⠿⠇⠘⣿⡘⢿⣯⡿⣟⣯⣿⢾⡿⣽⢣⢸⣿⢁⣾⣿⣿⣿⣿⣿⣿⣧⠆⠀⣿⣿⣾⣷⣆⢈⡿⣞⣟⣷⡄⠀⠀⠘⣷⠸⣿⣯⡇⢸⣿⣯⣿⡇⢸⠀⢹⣿⣿⡀⠀⠀⠈⢻⣄⠀⠂⠈⠀⠘⢽⠀⠀⠠⢉⢦⠰⠀⡀⠄⣀⠨⠀⠀⠀
⠀⣴⣧⠘⣿⡌⢿⣟⣿⢯⣿⣟⡿⣝⠆⡿⠃⣼⣿⣿⣿⣿⣿⣿⣿⣿⣸⠈⣿⣿⣿⣿⡿⠀⠹⣯⣛⣯⡆⢸⣯⣄⠙⠀⣿⣟⡇⣾⣿⣽⡿⡇⠘⠁⠀⠻⣿⡇⠀⠀⠄⠀⠹⣆⠀⠀⠀⠀⠈⠜⠁⠀⠨⠠⢉⠔⡁⠊⠄⡘⠀⠀⠈
⠀⢻⣿⣧⡘⣧⠆⢻⣯⣿⣻⣾⢿⡱⢲⢃⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡄⣿⣿⣷⡀⠀⠀⣶⣌⡙⠓⢂⣼⣿⠟⣀⡅⢻⣿⠀⣿⣽⣾⣿⠃⠀⣀⣀⣰⣿⡇⢰⠀⠀⠀⡀⠈⢧⡀⠀⠀⠀⠀⠀⠀⠀⠁⢂⠐⠠⢁⠂⠄⠐⠀⠀
⡩⠀⢿⣿⣷⡈⢟⡄⢹⡿⣽⣛⣮⠃⢡⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣄⠸⣿⣿⣿⣿⣿⡿⢋⣼⣿⡇⢸⡇⢰⣿⣯⣷⣿⠀⠀⢿⣿⣿⣿⠆⠈⢱⠀⠀⢀⠀⠈⠳⡀⠀⠀⠃⠀⠐⠱⠚⠲⠞⠳⠦⠈⠀⠀⠀⠤
⡱⢁⠘⣿⣿⣿⡄⠙⠄⡉⢻⡿⣅⠀⢺⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⠻⢿⣷⣌⠻⠿⠟⣫⣴⣿⣿⣿⡇⢸⠃⠈⣿⣽⣷⡇⠀⠀⢸⣿⡾⠟⠀⠀⠈⢆⠀⠀⠀⠄⠀⠱⡄⠀⠠⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⣱⠩⡀⠸⣿⡍⠀⣀⠀⠀⠈⢻⠖⠀⠀⠘⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣿⣿⣶⣶⣾⣿⣿⣿⣿⣿⣿⠇⡛⡰⢈⣿⣻⣾⠁⠀⠀⠉⠁⠀⠀⠀⠀⠀⠈⠆⠀⠀⠀⠀⠀⠘⢆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⣇⠣⠜⡀⢠⡅⠀⣿⣷⡄⢀⢀⢇⣦⠀⠀⠀⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠂⢁⡏⢸⣟⡞⡟⠀⠀⠀⠀⠀⠀⢀⣀⣤⣶⣾⣿⣿⣿⣶⣤⡀⠀⠈⢦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠸⣹⡐⠡⠀⢠⠀⣿⣿⠿⠆⠀⢞⡦⢯⠐⣦⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⣸⡇⣸⢯⡿⠁⠀⠀⠀⢀⣠⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⠀⠀⢣⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠑⢌⣃⠂⠀⠣⣹⣿⣦⠀⠀⣦⡈⠃⠀⡁⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣇⣰⣿⠃⣼⢯⠓⠀⠀⠀⠀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⠀⠡⠀⠀⠀⠠⡄⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢍⡀⠀⠙⢟⣿⣷⣄⠻⣿⡿⠃⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡏⠀⣯⡜⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⠀⠀⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠄⠀⠀⠡⣤⣬⣥⣤⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠠⢘⠶⠁⠀⠀⠀⠀⠀⢹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠋⡠⠁⠬⠁⠀⠀⠀⠀⠀⠀⠸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠇⠀⠀⠀⠀⠀⠀⠀⠁⢂⠐⡀⠄
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠁⡴⠋⠀⠁⠀⠀⠀⠀⢰⡇⠀⠀⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠆
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡁⠉⢙⣿⣿⣿⣿⣿⣿⣿⣿⠟⠠⠮⠁⠀⠀⠀⠀⠀⠀⠀⣾⣷⠀⠀⠘⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⢂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣯⣿⣿⣿⣿⣿⣿⠟⠀⠀⠂⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⡇⠀⠀⠹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠏⣠⣾⠀⢂⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⢂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉⠛⠿⠿⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⣿⣿⣿⣿⠀⠀⠀⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠋⣰⣿⣿⠄⠡⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠐⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠲⠖⠢⠀⢌⡉⠙⠛⠛⠛⠛⠛⣁⠤⠀⠀⠀⢀⠀⠀⠀⠀⠀⠀⢀⣼⣿⣿⣿⣿⣿⣇⠀⠀⠸⣿⣿⣿⣿⣿⣿⣿⡿⠁⢸⡿⣿⣿⠀⠈⠡⠀⠀⠰⢄⠢⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⢸⡏⢹⣷⠀⢀⠀⠀⢎⣱⢹⡸⢈⡹⡎⣀⠀⠀⢀⠀⠀⠀⠀⢀⣿⡿⣿⣏⣿⣹⣏⣿⠀⠀⠀⢿⣷⣿⣹⣿⣹⡿⠁⣶⠈⢸⢷⡏⢀⠀⠁⠀⠀⢾⣆⢉⡆⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠸⣤⡑⢨⢇⠲⡩⢆⡣⢄⡀⢂⡀⣠⣼⢿⡷⡿⣯⣟⣷⣻⢯⡿⡇⠀⠀⠸⣧⢿⣽⣾⠏⢁⣾⣻⠀⢈⠻⠀⣞⣧⢦⡄⢸⠢⠁⠀⠈⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⢀⠡⢈⠡⠒⠀⠀⠐⢻⠳⢮⡶⣜⢦⣣⡤⣤⣤⠟⣗⣏⡾⣵⣻⣞⣞⣳⢯⣟⢳⣇⠀⠄⠀⢷⣋⣷⣋⢤⡟⣾⢝⠂⠠⠀⢘⡳⣬⠞⣅⠘⠂⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⠁⠂⠄⢃⠢⢑⢂⡀⠀⠈⣟⡱⣚⢬⠗⣣⠝⣦⢫⠞⡭⣞⡱⢧⡳⣍⢾⡱⣞⢎⣧⢳⠀⠀⠀⢈⠵⣣⢟⢮⢽⡸⠋⠀⢰⣙⠀⢹⣊⠽⣜⠲⡄⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⢁⠘⡨⠄⡊⠔⡂⡔⠀⠀⢎⠱⣘⠪⡹⢡⠛⠴⠋⡞⣱⢣⡝⢬⡓⡭⢎⡵⣌⢏⠶⣩⠇⢈⢠⠈⡞⡵⢎⡳⢎⡑⠁⠀⡸⣜⠀⢠⠓⠞⡬⡱⡈⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠀⠀⢂⠡⢂⠥⡉⢔⡈⠆⢀⠀⠈⠄⠣⢡⢃⠹⡈⠣⠜⢂⢣⠚⡥⡱⡙⡜⢦⡙⢎⡱⢃⠆⠈⠀⠀⡜⡱⢎⡕⠊⢀⠌⠀⠰⡘⡄⠀⢐⠎⢥⠓⡡⠂⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⠰⢁⠂⠀⠀⠀⠀⠠⢀⠀⠁⠂⠜⢠⢃⡌⠀⢂⠄⠀⠀⠀⠊⠐⠨⠁⡜⠈⠢⢁⠢⠡⢱⠘⠤⣉⠦⠱⣉⠆⠀⠀⠀⡸⢑⢎⠈⠠⠌⠀⠀⢒⠱⡘⠄⠈⡜⢢⠉⠔⠁⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠀⠀⠀⠀⠀⠐⠀⡀⢂⠐⠠⡀⠄⡀⠈⠂⠈⠘⡄⢣⢁⡀⠠⠐⠂⠀⠀⠁⠂⠀⠃⠂⠁⠂⠐⠄⠃⠐⠂⠀⠀⠀⠡⠋⠀⠌⠂⠀⠀⡈⠆⢂⠱⠀⡈⠔⢂⠉⡄⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⠀⠈⠄⠐⠈⠄⡁⢂⠐⢀⠈⠐⠤⢈⠱⠀⡔⠠⡀⠄⡀⣀⠂⠡⠌⢂⠡⠒⠰⡀⠄⡀⢀⠠⢀⢂⠉⠀⠀⢀⠂⡘⠠⡁⠀⡐⠈⠔⡈⠰⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠄⠂⠁⠠⠈⠐⠠⠀⠄⡀⠂⡀⠄⡀⢀⠀⠁⠐⠁⠐⠈⠐⡀⠌⠡⠘⠠⢁⠊⠡⠐⡡⠈⠄⢂⠁⠂⠀⠀⠀⠂⠐⠁⠂⠀⠐⢀⠁⠂⠐⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠂⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⡈⢀⠡⠀⠀⢁⠀⠂⠐⠀⠂⠁⢀⠂⠐⢤⠄⡀⠈⠠⠁⠂⠄⡈⠄⠁⡀⠁⠀⠂⠀⠀⠀⠀⠀⠄⠀⠀⡀⠐⠈⠀⠠⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀'

# =================================================================
# CONFIG
# =================================================================
readonly ALLOWED_CMDS="cat grep awk sort uniq head tail wc cut tr rev nl tac"
readonly TIMEOUT_SECS=5
readonly MAX_OUTPUT_BYTES=50000
readonly MAX_ATTEMPTS_EASY=7
readonly MAX_ATTEMPTS_NORMAL=5
readonly MAX_ATTEMPTS_HARD=3
TOTAL_LEVELS=7
ACCENT=("$CYAN" "$LIME" "$YELLOW" "$MAGENTA" "$BLUE" "$ORANGE" "$RED")

declare -A MAN
MAN[cat]="cat [archivo]   - concatena y muestra archivos."
MAN[grep]="grep <patron>  - imprime lineas que contienen el patron."
MAN[awk]="awk 'programa'  - procesa por campos. \$1,\$2 columnas. {s+=\$1} acumula."
MAN[sort]="sort [-n] [-r] - ordena. -n numerico. -r invierte."
MAN[uniq]="uniq           - elimina duplicados ADYACENTES. Usa sort antes."
MAN[head]="head [-n N]    - primeras N lineas."
MAN[tail]="tail [-n N]    - ultimas N lineas."
MAN[wc]="wc [-l][-w][-c] - cuenta lineas, palabras o caracteres."
MAN[cut]="cut -d<sep> -f<N> - corta por <sep> y toma el campo N."
MAN[tr]="tr <A> <B>      - traduce/reemplaza caracteres."
MAN[rev]="rev            - invierte cada linea."
MAN[nl]="nl             - numera lineas."
MAN[tac]="tac            - lineas en orden inverso."

declare -a L_NAME L_DESC L_INPUT L_EXPECTED L_SOLUTION L_EXPLAIN L_HINT

L_NAME[1]="El Filtro"
L_DESC[1]="Deja pasar solo las lineas que contienen 'rojo'"
L_INPUT[1]=$'manzana rojo\nplatano amarillo\nuva morado\ntomate rojo\nlimon verde\nsandia verde\nfresa rojo'
L_EXPECTED[1]=$'manzana rojo\ntomate rojo\nfresa rojo'
L_SOLUTION[1]="grep rojo"
L_EXPLAIN[1]=$'grep <patron> busca lineas que contienen el patron.\nEs el filtro mas basico de Unix.'
L_HINT[1]="Usa: grep rojo"

L_NAME[2]="Orden Numerico"
L_DESC[2]="Ordena los numeros de menor a mayor"
L_INPUT[2]=$'5\n2\n8\n1\n9\n3'
L_EXPECTED[2]=$'1\n2\n3\n5\n8\n9'
L_SOLUTION[2]="sort -n"
L_EXPLAIN[2]=$'sort ordena alfabeticamente por defecto. Con -n\ncompara como numeros.'
L_HINT[2]="sort tiene opcion numerica."

L_NAME[3]="Unicos"
L_DESC[3]="Elimina duplicados (una copia, ordenados)"
L_INPUT[3]=$'perro\ngato\nperro\nraton\ngato\nperro'
L_EXPECTED[3]=$'gato\nperro\nraton'
L_SOLUTION[3]="sort | uniq"
L_EXPLAIN[3]=$'uniq elimina duplicados ADYACENTES. sort | uniq == sort -u.'
L_HINT[3]="uniq solo quita duplicados consecutivos. Ordena antes."

L_NAME[4]="Extraer Columna"
L_DESC[4]="De los de 'sistemas', muestra solo nombres, ordenados"
L_INPUT[4]=$'ana,sistemas\nluis,redes\nmarta,sistemas\npedro,redes\nsofia,sistemas'
L_EXPECTED[4]=$'ana\nmarta\nsofia'
L_SOLUTION[4]="grep sistemas | cut -d, -f1 | sort"
L_EXPLAIN[4]=$'grep filtra, cut extrae el campo 1, sort ordena.\nLas tuberias conectan salida -> entrada.'
L_HINT[4]="grep + cut -d, -f1 + sort."

L_NAME[5]="Suma Total"
L_DESC[5]="Suma todos los numeros y muestra el total"
L_INPUT[5]=$'10\n20\n30\n40'
L_EXPECTED[5]=$'100'
L_SOLUTION[5]=$'awk \'{s+=$1} END{print s}\''
L_EXPLAIN[5]=$'awk procesa linea por linea. {s+=$1} acumula el\ncampo 1 en s. END{print s} lo imprime al final.'
L_HINT[5]="awk '{s+=\$1} END{print s}'"

L_NAME[6]="Contar Errores"
L_DESC[6]="Cuenta lineas que contienen 'ERROR'"
L_INPUT[6]=$'ERROR disco lleno\nINFO iniciado\nERROR memoria\nWARNING lento\nERROR red\nINFO ok'
L_EXPECTED[6]=$'3'
L_SOLUTION[6]="grep ERROR | wc -l"
L_EXPLAIN[6]=$'grep filtra, wc -l cuenta lineas. Patron clasico\nde analisis de logs.'
L_HINT[6]="grep ERROR + wc -l"

L_NAME[7]="El Jefe Final"
L_DESC[7]="Suma los valores UNICOS de la lista"
L_INPUT[7]=$'5\n3\n5\n1\n3\n8\n1\n9'
L_EXPECTED[7]=$'26'
L_SOLUTION[7]=$'sort -n | uniq | awk \'{s+=$1} END{print s}\''
L_EXPLAIN[7]=$'sort -n ordena, uniq deja unicos, awk suma.\nUnicos: 1,3,5,8,9 -> 26.'
L_HINT[7]="Combina sort -n, uniq y awk."

# =================================================================
# UTILIDADES
# =================================================================
typewrite() { local t="$1" d="${2:-0.012}" i; for ((i=0; i<${#t}; i++)); do printf '%s' "${t:$i:1}"; sleep "$d"; done; printf '\n'; }

animate_art() {
    local art="$1" delay="${2:-0.02}" color="${3:-}" line
    [[ -z "$art" ]] && return
    while IFS= read -r line; do printf '%s%s%s\n' "$color" "$line" "$RESET"; sleep "$delay"; done <<< "$art"
}

animate_xp_bar() {
    local score=$1 max=$2 width=30
    local target=$(( score * width / max )) pct=$(( score * 100 / max ))
    local bar_color
    (( pct >= 70 )) && bar_color="$GREEN" || { (( pct >= 40 )) && bar_color="$YELLOW" || bar_color="$RED"; }
    local j
    printf '  XP [%s' "$bar_color"
    for ((j=0; j<target; j++)); do printf '#'; done
    printf '%s' "$RESET"
    for ((j=target; j<width; j++)); do printf '%s.%s' "$DIM" "$RESET"; done
    printf '] %d/%d\n' "$score" "$max"
}

show_comparison() {
    local expected="$1" got="$2"
    local -a exp_arr got_arr
    mapfile -t exp_arr <<< "$expected"; mapfile -t got_arr <<< "$got"
    local max_lines=${#exp_arr[@]}
    (( ${#got_arr[@]} > max_lines )) && max_lines=${#got_arr[@]}
    printf '\n  %s%sCOMPARACION%s\n' "$BOLD" "$WHITE" "$RESET"
    printf '  %-24s %-24s %s\n' "ESPERADO" "OBTENIDO" "MATCH"
    printf '  %-24s %-24s %s\n' "------------------------" "------------------------" "-----"
    local i e g
    for (( i=0; i<max_lines; i++ )); do
        e="${exp_arr[$i]:-<vacio>}"; g="${got_arr[$i]:-<vacio>}"
        printf '  %-24s %-24s ' "$e" "$g"
        if [[ "$e" == "$g" ]]; then printf '%s OK %s\n' "$GREEN" "$RESET"
        else printf '%s !! %s\n' "$RED" "$RESET"; fi
    done
    printf '\n'
}

show_man_page() {
    local cmd="$1"
    if [[ -n "${MAN[$cmd]:-}" ]]; then printf '  %s%s%s\n' "$CYAN" "${MAN[$cmd]}" "$RESET"
    else printf '  %sNo hay manual para: %s%s\n' "$RED" "$cmd" "$RESET"; fi
}

sanitize_name() {
    local n="$1"; n="${n//[^a-zA-Z0-9 ]/}"; n="${n:0:24}"
    n="${n#"${n%%[![:space:]]*}"}"; n="${n%"${n##*[![:space:]]}"}"
    printf '%s' "$n"
}

validate_pipeline() {
    local p="$1"
    p="${p#"${p%%[![:space:]]*}"}"; p="${p%"${p##*[![:space:]]}"}"
    [[ -z "$p" ]] && return 1
    if [[ "$p" == *";"* ]] || [[ "$p" == *"&"* ]] || [[ "$p" == *">"* ]] || [[ "$p" == *"<"* ]] \
    || [[ "$p" == *'`'* ]] || [[ "$p" == *'$('* ]]; then
        printf '  %s[!] Bloqueado: operadores de shell%s\n' "$RED" "$RESET" >&2; return 1
    fi
    if [[ "$p" == *"system"* ]] || [[ "$p" == *"getline"* ]]; then
        printf '  %s[!] Bloqueado: escapes de awk%s\n' "$RED" "$RESET" >&2; return 1
    fi
    local -a parts
    IFS='|' read -ra parts <<< "$p"
    local part cmd
    for part in "${parts[@]}"; do
        part="${part#"${part%%[![:space:]]*}"}"; part="${part%"${part##*[![:space:]]}"}"
        [[ -z "$part" ]] && return 1
        cmd="${part%% *}"
        if ! [[ " $ALLOWED_CMDS " == *" $cmd "* ]]; then
            printf '  %s[!] Comando no permitido: %s%s\n' "$RED" "$cmd" "$RESET" >&2; return 1
        fi
    done
    return 0
}

run_pipeline() {
    local pipeline="$1" input="$2" out
    out=$(printf '%s\n' "$input" | timeout "$TIMEOUT_SECS" bash -c "$pipeline" 2>/dev/null | head -c "$MAX_OUTPUT_BYTES")
    printf '%s' "$out"
}

compare_output() {
    local got="$1" exp="$2"
    got="${got#"${got%%[![:space:]]*}"}"; got="${got%"${got##*[![:space:]]}"}"
    exp="${exp#"${exp%%[![:space:]]*}"}"; exp="${exp%"${exp##*[![:space:]]}"}"
    [[ "$got" == "$exp" ]]
}

show_allowed() { printf '  %sComandos permitidos:%s\n    %s\n' "$CYAN" "$RESET" "$ALLOWED_CMDS"; }
wait_enter() { printf '\n  %sPresiona ENTER para continuar...%s' "$DIM" "$RESET"; read -r _; }
bell() { printf '\a'; }

# =================================================================
# EFECTOS
# =================================================================
shake() {
    local text="$1" color="${2:-$RED}" i off
    for i in 1 2 3 4 5 6; do
        off=$(( (i % 2 == 0) ? 1 : -1 ))
        printf '\r\033[K%*s%s%s%s\n' $((off+2)) "" "$color$BOLD" "$text" "$RESET"
        sleep 0.04
    done
}

glitch_text() {
    local text="$1" color="${2:-$CYAN}" i ch junk
    for ((i=0; i<${#text}; i++)); do
        ch="${text:$i:1}"
        if (( RANDOM % 6 == 0 )); then
            junk=$(printf '%s' "$ch" | tr 'A-Za-z0-9' '!@#$%^&')
            printf '%s%s%s' "$DIM$color" "$junk" "$RESET"
        else
            printf '%s%s%s' "$color" "$ch" "$RESET"
        fi
        sleep 0.022
    done
    printf '\n'
}

flash_line() {
    local color="$1" text="$2" i
    for i in 1 2 3; do
        printf '\r\033[K%s%s%s' "$color$BOLD" "$text" "$RESET"; sleep 0.12
        printf '\r\033[K'; sleep 0.08
    done
    printf '\r\033[K%s%s%s\n' "$color$BOLD" "$text" "$RESET"
}

# Reemplaza las estrellas por el arte de transición
particles() {
    local line
    while IFS= read -r line; do
        printf '%s%s%s\n' "$DIM$CYAN" "$line" "$RESET"
        sleep 0.008
    done <<< "$ART_TRANSITION"
    printf '\n'
}

progress_dots() {
    local cur=$1 total=$2 i
    for ((i=1; i<=total; i++)); do
        if   (( i < cur )); then printf '%s[#]%s' "$GREEN" "$RESET"
        elif (( i == cur )); then printf '%s%s[X]%s' "$BOLD" "$ORANGE" "$RESET"
        else                     printf '%s[ ]%s' "$DIM" "$RESET"; fi
        (( i < total )) && printf '%s--%s' "$DIM" "$RESET"
    done
    printf '\n'
}

# =================================================================
# INTRO
# =================================================================
show_game_intro() {
    clear
    printf '\n\n'
    animate_art "$ART_INTRO" 0.04 "$MAGENTA$BOLD"
    printf '\n'
    sleep 0.4
    printf '  %s%s' "$GOLD" "$BOLD"
    typewrite "  T U B E R I A   M A E S T R A" 0.04
    printf '%s\n' "$RESET"
    sleep 0.3
    printf '  %s' "$DIM"
    typewrite "  conecta. filtra. gana." 0.028
    printf '%s\n\n' "$RESET"
    sleep 0.4
    printf '  %s' "$DIM"
    typewrite "  [presiona ENTER]" 0.015
    printf '%s' "$RESET"; read -r _
}

# =================================================================
# MENU
# =================================================================
show_main_menu() {
    clear
    printf '\n'
    animate_art "$ART_MENU" 0.004 "$MAGENTA"
    printf '\n'
    printf '  %s%s╔══════════════════════════════════════════════╗%s\n' "$BOLD" "$CYAN" "$RESET"
    printf '  %s%s║%s         %s%sT U B E R I A   M A E S T R A%s%s          %s%s║%s\n' \
        "$BOLD" "$CYAN" "$RESET" "$BOLD" "$GOLD" "$RESET" "$BOLD" "$CYAN" "$BOLD" "$CYAN" "$RESET"
    printf '  %s%s╠══════════════════════════════════════════════╣%s\n' "$BOLD" "$CYAN" "$RESET"
    printf '  %s%s║%s  Operador:    %s%-27s%s       %s%s║%s\n' \
        "$BOLD" "$CYAN" "$RESET" "$GOLD" "$PLAYER_NAME" "$RESET" "$BOLD" "$CYAN" "$RESET"
    printf '  %s%s╠══════════════════════════════════════════════╣%s\n' "$BOLD" "$CYAN" "$RESET"
    printf '  %s%s║%s  %s[1]%s ▶  Jugar                              %s║%s\n' \
        "$BOLD" "$CYAN" "$RESET" "$BOLD$GREEN" "$RESET" "$CYAN" "$RESET"
    printf '  %s%s║%s  %s[2]%s ▶  Manual                             %s║%s\n' \
        "$BOLD" "$CYAN" "$RESET" "$BOLD$CYAN" "$RESET" "$CYAN" "$RESET"
    printf '  %s%s║%s  %s[3]%s ▶  Modo estudio                        %s║%s\n' \
        "$BOLD" "$CYAN" "$RESET" "$BOLD$YELLOW" "$RESET" "$CYAN" "$RESET"
    printf '  %s%s║%s  %s[4]%s ▶  Salir                              %s║%s\n' \
        "$BOLD" "$CYAN" "$RESET" "$BOLD$RED" "$RESET" "$CYAN" "$RESET"
    printf '  %s%s╚══════════════════════════════════════════════╝%s\n\n' "$BOLD" "$CYAN" "$RESET"
    printf '  %s> %s' "$DIM" "$RESET"
}

# =================================================================
# DIFICULTAD
# =================================================================
choose_difficulty() {
    while true; do
        clear
        printf '\n'
        printf '  %s%s╔══════════════════════════════════════════════╗%s\n' "$BOLD" "$ORANGE" "$RESET"
        printf '  %s%s║%s        %s%sS E L E C C I O N A   M O D O%s%s       %s%s║%s\n' \
            "$BOLD" "$ORANGE" "$RESET" "$BOLD" "$GOLD" "$RESET" "$BOLD" "$ORANGE" "$BOLD" "$ORANGE" "$RESET"
        printf '  %s%s╠══════════════════════════════════════════════╣%s\n' "$BOLD" "$ORANGE" "$RESET"
        printf '  %s%s║%s   %s[1]%s ▶  Facil   %s(%d intentos, pista -1)%s       %s║%s\n' \
            "$BOLD" "$ORANGE" "$RESET" "$BOLD$GREEN" "$RESET" "$DIM" "$MAX_ATTEMPTS_EASY" "$RESET" "$ORANGE" "$RESET"
        printf '  %s%s║%s   %s[2]%s ▶  Normal  %s(%d intentos, pista -2)%s       %s║%s\n' \
            "$BOLD" "$ORANGE" "$RESET" "$BOLD$YELLOW" "$RESET" "$DIM" "$MAX_ATTEMPTS_NORMAL" "$RESET" "$ORANGE" "$RESET"
        printf '  %s%s║%s   %s[3]%s ▶  Dificil %s(%d intentos, sin pista)%s      %s║%s\n' \
            "$BOLD" "$ORANGE" "$RESET" "$BOLD$RED" "$RESET" "$DIM" "$MAX_ATTEMPTS_HARD" "$RESET" "$ORANGE" "$RESET"
        printf '  %s%s╚══════════════════════════════════════════════╝%s\n\n' "$BOLD" "$ORANGE" "$RESET"
        printf '  %s> %s' "$DIM" "$RESET"; read -r diff_opt
        case "$diff_opt" in
            1) DIFF="facil";   DIFF_LABEL="FACIL";   MAX_ATTEMPTS=$MAX_ATTEMPTS_EASY;   HINT_COST=1; return ;;
            2) DIFF="normal";  DIFF_LABEL="NORMAL";  MAX_ATTEMPTS=$MAX_ATTEMPTS_NORMAL; HINT_COST=2; return ;;
            3) DIFF="dificil"; DIFF_LABEL="DIFICIL"; MAX_ATTEMPTS=$MAX_ATTEMPTS_HARD;   HINT_COST=2; return ;;
        esac
    done
}

# =================================================================
# BOSS INTRO
# =================================================================
show_boss_intro() {
    local i line

    clear
    sleep 0.3

    for i in 1 2 3 4 5; do
        clear
        printf '\n\n\n'
        if (( i % 2 == 1 )); then
            printf '  %s%s%s\n' "$RED$BOLD" "$ART_WARNING_BANNER" "$RESET"
            bell
        else
            printf '  %s%s%s\n' "$GOLD$BOLD" "$ART_WARNING_BANNER" "$RESET"
            bell
        fi
        sleep 0.18
    done
    printf '\n\n  %s%s%s\n\n' "$RED$BOLD" "$ART_WARNING_BANNER" "$RESET"
    sleep 0.5

    clear
    for i in 1 2 3; do
        printf '\n\n\n'
        printf '  %s%s   >>  JEFE FINAL DETECTADO  <<%s\n\n' "$RED" "$BOLD" "$RESET"
        printf '  %s%s      El Dragon de las Tuberias%s\n\n' "$GOLD" "$BOLD" "$RESET"
        printf '  %s%s      Nivel %d / %d%s\n' "$DIM" "$BOLD" "$TOTAL_LEVELS" "$TOTAL_LEVELS" "$RESET"
        bell
        sleep 0.35
        clear
        sleep 0.15
    done

    clear
    while IFS= read -r line; do
        printf '  %s%s%s\n' "$RED$DIM" "$line" "$RESET"
        sleep 0.025
    done <<< "$ART_DRAGON_FULL"
    sleep 0.3

    clear
    animate_art "$ART_DRAGON_FULL" 0.005 "$RED$BOLD"
    bell; bell; bell
    printf '\n  %s%s' "$RED" "$BOLD"
    typewrite '  "SOLO LOS VERDADEROS MAESTROS DE UNIX LLEGAN AQUI..."' 0.03
    printf '%s\n' "$RESET"
    sleep 0.4

    printf '  %s' "$DIM"
    typewrite '  [El Dragon de las Tuberias ha despertado]' 0.022
    printf '%s\n\n' "$RESET"
    sleep 0.6
    printf '  %s' "$DIM"
    typewrite '  [presiona ENTER para enfrentarlo]' 0.015
    printf '%s' "$RESET"; read -r _
}

# =================================================================
# DERROTA DEL DRAGON
# =================================================================
dragon_defeat_effect() {
    local -a lines
    mapfile -t lines <<< "$ART_DRAGON_FULL"
    local total=${#lines[@]} i j frame garbage
    local chars='@#$%&?!<>/'

    bell; bell
    for i in 1 2 3; do
        shake "      ¡¡ EL DRAGON RUGE !!" "$RED"
        sleep 0.05
    done
    printf '\n'
    sleep 0.2

    for frame in 1 2 3; do
        clear
        printf '\n'
        for ((i=0; i<total; i++)); do
            if (( RANDOM % 4 == 0 )); then
                garbage=""
                for ((j=0; j<${#lines[$i]}; j++)); do
                    if (( RANDOM % 2 == 0 )); then
                        garbage+="${chars:$((RANDOM % 10)):1}"
                    else
                        garbage+=" "
                    fi
                done
                printf '  %s%s%s\n' "$RED$DIM" "$garbage" "$RESET"
            else
                printf '  %s%s%s\n' "$RED" "${lines[$i]}" "$RESET"
            fi
        done
        bell; sleep 0.12
    done
    sleep 0.2

    for ((frame=0; frame<=total; frame+=2)); do
        clear
        printf '\n'
        for ((i=0; i<total; i++)); do
            if (( i < frame )); then
                garbage=""
                for ((j=0; j<${#lines[$i]}; j++)); do
                    if (( RANDOM % 5 == 0 )); then
                        garbage+="${chars:$((RANDOM % 10)):1}"
                    else
                        garbage+=" "
                    fi
                done
                printf '  %s%s%s\n' "$RED$DIM" "$garbage" "$RESET"
            else
                printf '  %s%s%s\n' "$RED" "${lines[$i]}" "$RESET"
            fi
        done
        (( frame % 4 == 0 )) && bell
        sleep 0.08
    done
    sleep 0.3

    for frame in 1 2 3 4 5 6 7 8; do
        clear
        printf '\n\n'
        if (( frame % 2 == 0 )); then
            printf '  %s%s%s\n' "$RED$BOLD" "$ART_DEFEAT_STAMP" "$RESET"
        else
            printf '  %s%s%s\n' "$GOLD$BOLD" "$ART_DEFEAT_STAMP" "$RESET"
        fi
        bell; sleep 0.1
    done
    printf '\n\n  %s%s%s\n\n' "$RED$BOLD" "$ART_DEFEAT_STAMP" "$RESET"

    particles 40
    sleep 0.4
    printf '\n  %s%s' "$GOLD" "$BOLD"
    typewrite "  El Dragon de las Tuberias ha sido DERROTADO." 0.03
    printf '%s\n' "$RESET"
    bell; bell
    sleep 0.5
    printf '  %s%s' "$GREEN" "$BOLD"
    typewrite "  Has liberado el reino de Unix." 0.03
    printf '%s\n\n' "$RESET"
    sleep 0.5
}

# =================================================================
# PROGRAMA PRINCIPAL
# =================================================================
show_game_intro

clear
printf '\n%s%s  IDENTIFICACION%s\n\n' "$BOLD" "$CYAN" "$RESET"
printf '  Como te llamas, operador? (ENTER para "Operador")\n  %s> %s' "$DIM" "$RESET"
read -r raw_name
PLAYER_NAME=$(sanitize_name "$raw_name"); [[ -z "$PLAYER_NAME" ]] && PLAYER_NAME="Operador"

while true; do
    show_main_menu
    read -r opt
    case "$opt" in
        1) choose_difficulty; break ;;
        2) clear; printf '\n%s%s  MANUAL%s\n\n' "$BOLD" "$WHITE" "$RESET"
           for cmd in $ALLOWED_CMDS; do show_man_page "$cmd"; done
           wait_enter ;;
        3) clear; printf '\n%s%s  MODO ESTUDIO%s\n\n  Continuar? [s/N]: ' "$BOLD" "$YELLOW" "$RESET"
           read -r ans
           if [[ "${ans,,}" == "s" ]]; then
               for ((i=1; i<=TOTAL_LEVELS; i++)); do
                   printf '\n  %sNivel %d - %s%s\n    Reto:     %s\n    Solucion: %s%s%s\n' \
                       "$BOLD" "$i" "${L_NAME[$i]}" "$RESET" "${L_DESC[$i]}" "$CYAN" "${L_SOLUTION[$i]}" "$RESET"
               done
               wait_enter
           fi ;;
        4) printf '  Hasta luego, %s.\n' "$PLAYER_NAME"; exit 0 ;;
    esac
done

total_score=0
levels_cleared=0
max_score=$((TOTAL_LEVELS * 10))
declare -a LEVEL_RESULT LEVEL_SCORE LEVEL_TRIES LEVEL_HINT
GAME_START=$SECONDS

for (( level = 1; level <= TOTAL_LEVELS; level++ )); do
    clear
    local_color="${ACCENT[$(( (level-1) % ${#ACCENT[@]} ))]}"

    if (( level == TOTAL_LEVELS )); then
        show_boss_intro
        clear
    fi

    progress_dots "$level" "$TOTAL_LEVELS"
    printf '\n'

    if (( level == TOTAL_LEVELS )); then
        printf '  %s%s╔══════════════════════════════════════════════════╗%s\n' "$BOLD" "$RED" "$RESET"
        printf '  %s%s║%s  %s!! NIVEL %d / %d  -  %-20s%s %s!!%s %s║%s\n' \
            "$BOLD" "$RED" "$RESET" "$BOLD$RED" "$level" "$TOTAL_LEVELS" "${L_NAME[$level]}" "$RESET" "$BOLD$RED" "$RESET" "$BOLD" "$RED" "$RESET"
        printf '  %s%s╚══════════════════════════════════════════════════╝%s\n\n' "$BOLD" "$RED" "$RESET"
    else
        printf '  %s%s╔══════════════════════════════════════════════════╗%s\n' "$BOLD" "$local_color" "$RESET"
        printf '  %s%s║%s   NIVEL %d / %d  -  %s%-22s%s %s║%s\n' \
            "$BOLD" "$local_color" "$RESET" "$level" "$TOTAL_LEVELS" "$BOLD" "${L_NAME[$level]}" "$RESET" "$BOLD" "$local_color" "$RESET"
        printf '  %s%s╚══════════════════════════════════════════════════╝%s\n\n' "$BOLD" "$local_color" "$RESET"
    fi

    printf '  %s%s%s\n\n' "$BOLD" "${L_DESC[$level]}" "$RESET"

    printf '  %sENTRADA:%s\n' "$YELLOW" "$RESET"
    while IFS= read -r line; do
        printf '      %s%s%s\n' "$DIM" "$line" "$RESET"; sleep 0.02
    done <<< "${L_INPUT[$level]}"

    printf '\n  %sSALIDA ESPERADA:%s\n' "$GREEN" "$RESET"
    while IFS= read -r line; do
        printf '      %s%s%s\n' "$GREEN" "$line" "$RESET"; sleep 0.02
    done <<< "${L_EXPECTED[$level]}"
    printf '\n'

    animate_xp_bar "$total_score" "$max_score"
    printf '\n'

    attempts_left=$MAX_ATTEMPTS; hint_used=0; level_solved=0; tries=0

    while (( attempts_left > 0 )); do
        potential=$(( 10 - tries * 2 - (hint_used ? HINT_COST : 0) ))
        (( potential < 0 )) && potential=0
        printf '  %s[Intentos: %d/%d]%s [Puntos: %s%d/10%s]\n' \
            "$ORANGE" "$attempts_left" "$MAX_ATTEMPTS" "$RESET" "$GOLD" "$potential" "$RESET"
        printf '  %s[%s]> %s' "$local_color" "${L_NAME[$level]}" "$RESET"
        if ! IFS= read -r input; then printf '\n  Saliendo...\n'; exit 0; fi

        case "$input" in
            ayuda|help|\?)
                show_allowed
                printf '  %sEspeciales:%s ayuda, pista, probar <tuberia>, man <cmd>, salir\n\n' "$BOLD" "$RESET"
                continue ;;
            pista|hint)
                if [[ "$DIFF" == "dificil" ]]; then printf '  %sEn DIFICIL no hay pistas.%s\n\n' "$RED" "$RESET"; continue; fi
                if (( hint_used == 0 )); then
                    printf '  %sPISTA (costo: %d pts):%s %s\n\n' "$YELLOW" "$HINT_COST" "$RESET" "${L_HINT[$level]}"
                    hint_used=1
                else printf '  Ya usaste la pista.\n\n'; fi
                continue ;;
            probar\ *|test\ *|ver\ *|preview\ *)
                local_pipe="${input#* }"
                if ! validate_pipeline "$local_pipe" 2>/dev/null; then
                    printf '  %sTuberia invalida (no consume intento).%s\n\n' "$RED" "$RESET"; continue
                fi
                local_got=$(run_pipeline "$local_pipe" "${L_INPUT[$level]}")
                printf '  %sPreview (no consume intento):%s\n' "$CYAN" "$RESET"
                if [[ -z "$local_got" ]]; then printf '    %s(vacio)%s\n' "$DIM" "$RESET"
                else printf '%s\n' "$local_got" | sed 's/^/    /'; fi
                printf '\n'; continue ;;
            man\ *|manual\ *) show_man_page "${input#* }"; printf '\n'; continue ;;
            salir|quit|exit) printf '  Saliendo...\n'; exit 0 ;;
        esac

        [[ -z "$input" ]] && continue

        if ! validate_pipeline "$input" 2>/dev/null; then
            printf '  %sTuberia invalida (no consume intento).%s\n\n' "$RED" "$RESET"; continue
        fi

        tries=$((tries + 1))
        attempts_left=$((attempts_left - 1))
        got=$(run_pipeline "$input" "${L_INPUT[$level]}")

        if compare_output "$got" "${L_EXPECTED[$level]}"; then
            level_solved=1; break
        fi

        bell
        shake "  [NO COINCIDE] Intento $tries fallido" "$RED"
        show_comparison "${L_EXPECTED[$level]}" "$got"

        if (( attempts_left > 0 )); then
            printf '  %sTe quedan %d intentos.%s\n\n' "$YELLOW" "$attempts_left" "$RESET"
        else
            printf '  %sSin intentos. Mostrando solucion...%s\n\n' "$RED" "$RESET"
            particles 12
        fi
    done

    if (( level_solved == 1 )); then
        earned=$(( 10 - (tries - 1) * 2 - (hint_used ? HINT_COST : 0) ))
        (( earned < 1 )) && earned=1
        total_score=$((total_score + earned))
        levels_cleared=$((levels_cleared + 1))
        LEVEL_RESULT[$level]="OK"; LEVEL_SCORE[$level]=$earned
        LEVEL_TRIES[$level]=$tries; LEVEL_HINT[$level]=$hint_used

        bell
        flash_line "$GREEN" "  ✦  ¡NIVEL SUPERADO!  ✦"
        particles 15
        printf '\n  %s+%d puntos%s (intentos: %d, pista: %s)\n' \
            "$GREEN" "$earned" "$RESET" "$tries" "$([[ $hint_used == 1 ]] && echo "si" || echo "no")"
        printf '\n  %s%s%s\n' "$DIM" "${L_EXPLAIN[$level]}" "$RESET"

        if (( level == TOTAL_LEVELS )); then
            sleep 0.6
            dragon_defeat_effect
        else
            wait_enter
        fi
    else
        LEVEL_RESULT[$level]="FAIL"; LEVEL_SCORE[$level]=0
        LEVEL_TRIES[$level]=$MAX_ATTEMPTS; LEVEL_HINT[$level]=0
        printf '\n  %sLa solucion era:%s %s%s%s\n' "$BOLD" "$RESET" "$CYAN" "${L_SOLUTION[$level]}" "$RESET"
        printf '\n  %s%s%s\n' "$DIM" "${L_EXPLAIN[$level]}" "$RESET"
        if (( level == TOTAL_LEVELS )); then
            sleep 0.6
            dragon_defeat_effect
        else
            wait_enter
        fi
    fi
done

# ---------- RESULTADOS ----------
clear
GAME_TIME=$((SECONDS - GAME_START))
mins=$((GAME_TIME / 60)); secs=$((GAME_TIME % 60))
pct=$(( total_score * 100 / max_score ))

printf '\n%s%s  ╔══════════════════════════════════════════════════╗\n' "$BOLD" "$GOLD"
printf '  ║            TUBERIA MAESTRA - RESULTADOS          ║\n'
printf '  ╚══════════════════════════════════════════════════╝%s\n\n' "$RESET"

printf '  Operador:    %s%s%s\n' "$GOLD" "$PLAYER_NAME" "$RESET"
printf '  Dificultad:  %s%s%s\n' "$ORANGE" "$DIFF_LABEL" "$RESET"
printf '  Tiempo:      %s%dm %ds%s\n\n' "$CYAN" "$mins" "$secs" "$RESET"

printf '  %s%sNIVEL                          RESULTADO   PUNTOS%s\n' "$BOLD" "$WHITE" "$RESET"
printf '  %s------------------------------ ----------  ------%s\n' "$DIM" "$RESET"
for (( i=1; i<=TOTAL_LEVELS; i++ )); do
    res="${LEVEL_RESULT[$i]:-FAIL}"; sc="${LEVEL_SCORE[$i]:-0}"
    tr="${LEVEL_TRIES[$i]:-0}"; hn="${LEVEL_HINT[$i]:-0}"
    if [[ "$res" == "OK" ]]; then marker="${GREEN}OK${RESET}"; else marker="${RED}FAIL${RESET}"; fi
    printf '  %-30s %s        %2d/10  ' "${L_NAME[$i]}" "$marker" "$sc"
    if [[ "$res" == "OK" ]]; then
        printf '%s(intentos: %d, pista: %s)%s\n' "$DIM" "$tr" "$([[ $hn == 1 ]] && echo "si" || echo "no")" "$RESET"
    else
        printf '%s(agotados)%s\n' "$DIM" "$RESET"
    fi
done
printf '\n'

animate_xp_bar "$total_score" "$max_score"
printf '\n  %s%sTOTAL: %d / %d  (%d%%)%s\n' "$BOLD" "$GOLD" "$total_score" "$max_score" "$pct" "$RESET"

if (( levels_cleared == TOTAL_LEVELS )); then
    printf '\n  %s%s  ✦ PERFECTO. Has dominado las tuberías. ✦%s\n' "$GREEN" "$BOLD" "$RESET"
    bell; bell; bell
    printf '\n'
    animate_art "$ART_FAIRY" 0.02 "$PINK$BOLD"
    printf '\n  %s%s  La Dama de las Tuberías te sonríe.  %s\n\n' "$PINK" "$BOLD" "$RESET"
elif (( levels_cleared > 0 )); then
    printf '\n  %sHas resuelto %d de %d niveles.%s\n' "$YELLOW" "$levels_cleared" "$TOTAL_LEVELS" "$RESET"
    printf '\n'
    animate_art "$ART_FAIRY" 0.02 "$PINK$BOLD"
    printf '\n'
else
    printf '\n  %sSigue practicando. Las tuberías se dominan con uso.%s\n' "$ORANGE" "$RESET"
    printf '\n'
    animate_art "$ART_FAIRY" 0.02 "$PINK$BOLD"
    printf '\n'
fi

printf '\n  %s[1]%s Jugar de nuevo\n  %s[2]%s Salir\n\n' "$BOLD" "$RESET" "$BOLD" "$RESET"
printf '  %s> %s' "$DIM" "$RESET"; read -r again
if [[ "$again" == "1" ]]; then exec "$0"; fi
printf '\n  Hasta luego, %s.\n\n' "$PLAYER_NAME"
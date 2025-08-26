#!/bin/bash

RED="\033[31m"
GREEN="\033[32m"
BEZ="\033[38;5;223m"
BLUE="\033[34m"
NC="\033[0m"

# cycuchy-logo
echo -e "$BEZ" && cat ./logo.txt && echo -e "$NC"


wersja() {
# wersja systemu
grep -m1 '^NAME=' /etc/os-release | cut -d= -f2- | tr -d '"'
}

echo -e "$GREEN" "OS:" "$BLUE" $(wersja) "$NC"

# wersja kernela
echo -e "$GREEN" "KERNEL:" "$BLUE" $(uname -r) "$NC"

model() {
LC_ALL=C lscpu | grep "Model name" | sed 's/Model name://g'| sed 's/^[[:space:]]*//'
}

echo -e "$GREEN" "CPU:" "$BLUE" $(model) "$NC"


# jaki desktop wariacie?
echo -e "$GREEN" "DE:" "$BLUE" $XDG_SESSION_DESKTOP "$NC"

# jaki rodzaj sesji wariacie?
echo -e "$GREEN" "WM:" "$BLUE" $XDG_SESSION_TYPE "$NC"

# jaka grafa wariacie?
echo -e "$GREEN" "GPU:" "$BLUE" $(lspci | grep -i vga | sed -E 's/.*Radeon ([^]]+).*/Radeon \1/') "$NC"

# ile żeś ramu zużył chujku?
used=$(free -h --si | awk 'NR==2{print $3}' | sed 's/G/GB/')
total=$(free -h --si | awk 'NR==2{print $2}' | sed 's/G/GB/')
percent=$(free | awk 'NR==2{printf("%.0f", $3/$2*100)}')

printf "$GREEN Memory: ${NC} ${BLUE}%s / %s${NC} ${GREEN}(%s%%)${NC}\n" "$used" "$total" "$percent"





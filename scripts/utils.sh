#!/bin/bash
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
BOLD='\033[1m'
NC='\033[0m'

clear_screen(){
	clear
}

show_banner(){
	clear
	echo -e "${CYAN}"
	echo "================================================"
	echo "        Linux Server Health Monitor"
	echo "================================================"
	echo -e "${NC}"
	echo
}

section_header(){
	echo
	echo -e "${BLUE}--------------------------------------------------------------${NC}"
	echo -e "${BOLD}$1${NC}"
	echo -e "${BLUE}--------------------------------------------------------------${NC}"
}

divider(){
	echo "--------------------------------------------------------------"
}

success() {

	echo -e "${GREEN}[SUCCESS]${NC} $1"

}

info() {

	echo -e "${CYAN}[INFO]${NC} $1"

}

warning() {

	echo -e "${YELLOW}[WARNING]${NC} $1"

}

error() {

	echo -e "${RED}[ERROR]${NC} $1"

}

pause(){
	echo
	read -rp "Press enter to continue.."
}

loading(){
	local spin='-/|\'
	local i=0
	echo Loading
	while [ $i -lt 20 ]; do
		printf "\b${spin: i%4:1}"
		sleep 0.1
		((i++))
	done
	printf "\nDone\n"
}

print_item(){
	printf "%-25s : %s\n" "$1" "$2"
}

title(){
	echo
	echo -e "${MAGENTA} $1 ${NC}"
	divider
}

check_command(){
	command -v "$1" >/dev/null 2>&1
}

check_dependencies(){
	local commands=(
		hostname
		uname
		uptime
		lscpu
		free
		df
		lsblk
		ip
		ss
		ps
		top
		who
		id
		groups
		date
	)
	local missing=0
	for cmd in "${commands[@]}"; do
		if ! check_command "$cmd"; then
			error "$cmd not installed"
			missing=1
		fi
	done
	
	if [[ "$missing" == 1 ]]; then 
		echo
		error "Install the missing packages pls"
		exit 1
	fi
}

require_root(){
	if [[ "$EUID" != 0 ]]; then
		echo Running without root privileges
		echo Some info may not be available
	fi
}

about(){
	show_banner
	echo "Project name	: Linux Server Health Monitor"
	echo "Language		: Bash"
	echo "Platform 		: Linux"
	echo "Features 		:-"
	divider
	echo "✔ System Monitoring"
	echo "✔ CPU Monitoring"
	echo "✔ Memory Monitoring"
	echo "✔ Disk Monitoring"
	echo "✔ Network Monitoring"
	echo "✔ User Information"
	echo "✔ Process Monitoring"
	echo "✔ Health Report Generation"
}

progress_bar(){
	echo 
	for i in {1..30}; do
		printf "█"
    		sleep 0.02
	done
	printf "\n \n"
}

goodbye() {

	echo
	success "Thank you for using Linux Server Health Monitor."
	echo "Goodbye!"
	echo

}

# -----------------------------
# Export Colors
# -----------------------------
export RED
export GREEN
export YELLOW
export BLUE
export MAGENTA
export CYAN
export WHITE
export BOLD
export NC
